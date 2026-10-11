# Seed.asmo for PA-RISC (HP 9000 B160L)
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        ldil L%boot_stack_top, %r30
        ldo R%boot_stack_top(%r30), %r30
        bl %r2, f___start
        nop
halted:
        b halted
        nop
f___start:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo 2(%r0), %r28
        ldil L%g_OWNER, %r1
        ldo R%g_OWNER(%r1), %r1
        stw %r28 -> 0(%r1)
        bl %r2, f_main
        nop
        b halted
        nop
f___putc:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
L1:
        ldil L%0xffd05805, %r28
        ldo 5(%r28), %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        and %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L2
        nop
        b L1
        nop
L2:
        ldil L%0xffd05800, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f___getc:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldil L%0xffd05805, %r28
        ldo 5(%r28), %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        and %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L3
        nop
        ldo -1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L3:
        ldil L%0xffd05800, %r28
        ldb -> %r28: 0(%r28)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f___shl:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
L5:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L6
        nop
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> 12(%r3)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> 8(%r3)
        b L5
        nop
L6:
        ldw -> %r28: 12(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f___shr:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
L7:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L8
        nop
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 0(%r30)
        ldo 4(%r30), %r30
        extrs %r28, 30, 31, %r28
        stw %r28 -> 12(%r3)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> 8(%r3)
        b L7
        nop
L8:
        ldw -> %r28: 12(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f___mul:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -12(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldo 32(%r0), %r28
        stw %r28 -> -12(%r3)
L9:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L11
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        and %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L12
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
L12:
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> 12(%r3)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 0(%r30)
        ldo 4(%r30), %r30
        extrs %r28, 30, 31, %r28
        stw %r28 -> 8(%r3)
L10:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L9
        nop
L11:
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f___div:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -8(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 1(%r0), %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L14
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L14:
L16:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L17
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> 8(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L16
        nop
L17:
L18:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L19
        nop
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L20
        nop
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> 12(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r29, %r28, %r28
        stw %r28 -> -4(%r3)
L20:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 0(%r30)
        ldo 4(%r30), %r30
        extrs %r28, 30, 31, %r28
        stw %r28 -> 8(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 0(%r30)
        ldo 4(%r30), %r30
        extrs %r28, 30, 31, %r28
        stw %r28 -> -8(%r3)
        b L18
        nop
L19:
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f___mod:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___div
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_puts:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
L22:
        ldw -> %r28: 8(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L23
        nop
        ldw -> %r28: 8(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> 8(%r3)
        b L22
        nop
L23:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_putn:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L24
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___div
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
L24:
        ldo 48(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mod
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_nl:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo 13(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldo 10(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_head:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo 32(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_seal:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x5b4e, %r28
        ldo 846(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_write:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x5b4e, %r28
        ldo 846(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 20(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_seal
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x5d4e, %r28
        ldo 1358(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: 24(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_fill:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -8(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldw -> %r28: 12(%r3)
        stw %r28 -> -8(%r3)
L26:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L28
        nop
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
L27:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L26
        nop
L28:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_start:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 15(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo -16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        and %r29, %r28, %r28
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        stw %r28 -> 0(%r1)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo -16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        and %r29, %r28, %r28
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        stw %r28 -> 0(%r1)
        ldo 0(%r0), %r28
        ldil L%g_TM_FAULTS, %r1
        ldo R%g_TM_FAULTS(%r1), %r1
        stw %r28 -> 0(%r1)
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 256(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L29
        nop
        ldo 0(%r0), %r28
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        stw %r28 -> 0(%r1)
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L29:
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 229(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_fill
        nop
        ldo 12(%r30), %r30
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_write
        nop
        ldo 20(%r30), %r30
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_inside:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_head
        nop
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_holds:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_head
        nop
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_sound:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -4(%r3)
        ldw -> %r28: 8(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x5b4e, %r28
        ldo 846(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L33
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 20(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_seal
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L33:
        comclr,<> %r28, %r0, %r0
        b L31
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L31:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_head
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L36
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<= %r29, %r1, %r28
        ldo 1(%r0), %r28
L36:
        comclr,<> %r28, %r0, %r0
        b L34
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L34:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L37
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x5d4e, %r28
        ldo 1358(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L37:
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_next:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_sound
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L40
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 20(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_seal
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L40:
        comclr,<> %r28, %r0, %r0
        b L38
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L38:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> 8(%r3)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L41
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L41:
        ldw -> %r28: 8(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_find:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L43
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L43:
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -4(%r3)
L45:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L46
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L49
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
L49:
        comclr,<> %r28, %r0, %r0
        b L47
        nop
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L47:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_next
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        b L45
        nop
L46:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_free:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -8(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -8(%r3)
L50:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L52
        nop
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L52:
        comclr,<> %r28, %r0, %r0
        b L51
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L53
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_holds
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
L53:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_next
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -8(%r3)
        b L50
        nop
L51:
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_largest:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -8(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -8(%r3)
L55:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L57
        nop
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L57:
        comclr,<> %r28, %r0, %r0
        b L56
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L60
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L61
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_holds
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_holds
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<= %r29, %r1, %r28
        ldo 1(%r0), %r28
L61:
L60:
        comclr,<> %r28, %r0, %r0
        b L58
        nop
        ldw -> %r28: -8(%r3)
        stw %r28 -> -4(%r3)
L58:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_next
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -8(%r3)
        b L55
        nop
L56:
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_may:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        bl %r2, f_tm_free
        nop
        stw %r28 -> -4(%r3)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L62
        nop
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L62:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4096(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L64
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L64:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___div
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_give:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -32(%r30), %r30
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L68
        nop
        ldw -> %r28: 20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L68
        nop
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L68
        nop
        ldw -> %r28: 20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_may
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<= %r29, %r1, %r28
        ldo 1(%r0), %r28
L68:
        comclr,<> %r28, %r0, %r0
        b L66
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L66:
        bl %r2, f_tm_head
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 15(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo -16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        and %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -8(%r3)
L69:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L70
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L73
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L73
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L74
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L74:
L73:
        comclr,<> %r28, %r0, %r0
        b L71
        nop
        b L70
        nop
L71:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_next
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -8(%r3)
        b L69
        nop
L70:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L75
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L75:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -12(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_head
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L77
        nop
        ldw -> %r28: -12(%r3)
        stw %r28 -> -4(%r3)
L77:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -16(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_head
        nop
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -20(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -24(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -28(%r3)
        ldw -> %r28: -20(%r3)
        stw %r28 -> -32(%r3)
L79:
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -32(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L81
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 229(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L82
        nop
        ldo 1(%r0), %r28
        stw %r28 -> -24(%r3)
L82:
L80:
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -28(%r3)
        b L79
        nop
L81:
        ldw -> %r28: -24(%r3)
        comclr,<> %r28, %r0, %r0
        b L84
        nop
        ldil L%g_TM_FAULTS, %r1
        ldo R%g_TM_FAULTS(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldil L%g_TM_FAULTS, %r1
        ldo R%g_TM_FAULTS(%r1), %r1
        stw %r28 -> 0(%r1)
        ldil L%s_1, %r28
        ldo R%s_1(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_nl
        nop
L84:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L86
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_write
        nop
        ldo 20(%r30), %r30
L86:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_write
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_head
        nop
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_fill
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -16(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_take:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -20(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L90
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L90
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L90:
        comclr,<> %r28, %r0, %r0
        b L88
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L88:
        ldw -> %r28: -4(%r3)
        stw %r28 -> -8(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -12(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L93
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L93
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_sound
        nop
        ldo 4(%r30), %r30
L93:
        comclr,<> %r28, %r0, %r0
        b L91
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
L91:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L96
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x5d4e, %r28
        ldo 1358(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L96:
        comclr,<> %r28, %r0, %r0
        b L94
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -20(%r3)
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L99
        nop
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_sound
        nop
        ldo 4(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L99
        nop
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L99:
        comclr,<> %r28, %r0, %r0
        b L97
        nop
        ldw -> %r28: -20(%r3)
        stw %r28 -> -8(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
L97:
L94:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 229(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_fill
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_write
        nop
        ldo 20(%r30), %r30
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_hand:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L102
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L102
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L102
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
L102:
        comclr,<> %r28, %r0, %r0
        b L100
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L100:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 20(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_seal
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_lock:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L105
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L105
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L105:
        comclr,<> %r28, %r0, %r0
        b L103
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L103:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 20(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_seal
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_whose:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L106
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L106:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_off:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -12(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 1(%r0), %r28
        stw %r28 -> -8(%r3)
L108:
        ldw -> %r28: -8(%r3)
        comclr,<> %r28, %r0, %r0
        b L110
        nop
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L110:
        comclr,<> %r28, %r0, %r0
        b L109
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -12(%r3)
L111:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L112
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L115
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L116
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L116:
L115:
        comclr,<> %r28, %r0, %r0
        b L113
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_take
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldo 1(%r0), %r28
        stw %r28 -> -8(%r3)
        b L112
        nop
L113:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_next
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -12(%r3)
        b L111
        nop
L112:
        b L108
        nop
L109:
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_leave:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L117
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L117:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_off
        nop
        ldo 8(%r30), %r30
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_end_call:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L119
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L119:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_off
        nop
        ldo 8(%r30), %r30
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_list:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -8(%r30), %r30
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L121
        nop
        ldil L%s_2, %r28
        ldo R%s_2(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_nl
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L121:
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -4(%r3)
L123:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L124
        nop
        ldil L%s_3, %r28
        ldo R%s_3(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_4, %r28
        ldo R%s_4(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_5, %r28
        ldo R%s_5(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L125
        nop
        ldil L%s_6, %r28
        ldo R%s_6(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        b L126
        nop
L125:
        ldil L%s_7, %r28
        ldo R%s_7(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -8(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L127
        nop
        ldil L%s_8, %r28
        ldo R%s_8(%r28), %r28
        b L128
        nop
L127:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L129
        nop
        ldil L%s_9, %r28
        ldo R%s_9(%r28), %r28
        b L130
        nop
L129:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L131
        nop
        ldil L%s_10, %r28
        ldo R%s_10(%r28), %r28
        b L132
        nop
L131:
        ldil L%s_11, %r28
        ldo R%s_11(%r28), %r28
L132:
L130:
L128:
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -8(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L133
        nop
        ldil L%s_12, %r28
        ldo R%s_12(%r28), %r28
        b L134
        nop
L133:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L135
        nop
        ldil L%s_13, %r28
        ldo R%s_13(%r28), %r28
        b L136
        nop
L135:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L137
        nop
        ldil L%s_14, %r28
        ldo R%s_14(%r28), %r28
        b L138
        nop
L137:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L139
        nop
        ldil L%s_15, %r28
        ldo R%s_15(%r28), %r28
        b L140
        nop
L139:
        ldil L%s_16, %r28
        ldo R%s_16(%r28), %r28
L140:
L138:
L136:
L134:
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
L126:
        bl %r2, f_tm_nl
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_next
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        b L123
        nop
L124:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_tm_check:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -32(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -12(%r3)
L141:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L143
        nop
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L143:
        comclr,<> %r28, %r0, %r0
        b L142
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -16(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_sound
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L144
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldil L%s_17, %r28
        ldo R%s_17(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x5b4e, %r28
        ldo 846(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L148
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 20(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_seal
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L148:
        comclr,<> %r28, %r0, %r0
        b L146
        nop
        ldil L%s_18, %r28
        ldo R%s_18(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_nl
        nop
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L146:
        ldil L%s_19, %r28
        ldo R%s_19(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_20, %r28
        ldo R%s_20(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_nl
        nop
        b L145
        nop
L144:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L149
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -20(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_holds
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -24(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -28(%r3)
        ldw -> %r28: -24(%r3)
        stw %r28 -> -32(%r3)
L151:
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -32(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L153
        nop
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 229(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L154
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldil L%s_21, %r28
        ldo R%s_21(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_FROM, %r1
        ldo R%g_TM_FROM(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_22, %r28
        ldo R%s_22(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_nl
        nop
        b L153
        nop
L154:
L152:
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -28(%r3)
        b L151
        nop
L153:
L149:
L145:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_next
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -12(%r3)
        b L141
        nop
L142:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L156
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldil L%s_23, %r28
        ldo R%s_23(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_nl
        nop
L156:
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_at:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_new:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L158
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L158:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x7b56, %r28
        ldo 854(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_set:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldw -> %r28: 24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_at
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: 20(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_put:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_at
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_get:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_at
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_row:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -8(%r30), %r30
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_get
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L162
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_whose
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L162:
        comclr,<> %r28, %r0, %r0
        b L160
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L160:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -8(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L165
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L165:
        comclr,<> %r28, %r0, %r0
        b L163
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L163:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_holds
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___div
        nop
        ldo 8(%r30), %r30
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_check:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -40(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_whose
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -8(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L168
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L168
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L168
        nop
        ldw -> %r28: 8(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x7b56, %r28
        ldo 854(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L168:
        comclr,<> %r28, %r0, %r0
        b L166
        nop
        ldo -1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L166:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -12(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L171
        nop
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_holds
        nop
        ldo 4(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<= %r29, %r1, %r28
        ldo 1(%r0), %r28
L171:
        comclr,<> %r28, %r0, %r0
        b L169
        nop
        ldo -1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L169:
        ldo 0(%r0), %r28
        stw %r28 -> -16(%r3)
        ldw -> %r28: -12(%r3)
        stw %r28 -> -40(%r3)
L172:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -40(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L174
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_at
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -20(%r3)
        ldw -> %r28: -20(%r3)
        ldw -> %r28: 0(%r28)
        stw %r28 -> -24(%r3)
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -28(%r3)
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -32(%r3)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L177
        nop
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 15(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
L177:
        comclr,<> %r28, %r0, %r0
        b L175
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L175:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L178
        nop
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L182
        nop
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L182
        nop
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L182
        nop
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
L182:
        comclr,<> %r28, %r0, %r0
        b L180
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L180:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L185
        nop
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L186
        nop
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
L186:
L185:
        comclr,<> %r28, %r0, %r0
        b L183
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L183:
L178:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 11(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L187
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_row
        nop
        ldo 12(%r30), %r30
        stw %r28 -> -36(%r3)
        ldw -> %r28: -36(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L191
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_row
        nop
        ldo 12(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -36(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
L191:
        comclr,<> %r28, %r0, %r0
        b L189
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L189:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 14(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L194
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_row
        nop
        ldo 12(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -36(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
L194:
        comclr,<> %r28, %r0, %r0
        b L192
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L192:
L187:
L173:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L172
        nop
L174:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_work:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -40(%r30), %r30
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_at
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldw -> %r28: 0(%r28)
        stw %r28 -> -8(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L195
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L195:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L197
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L197:
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_get
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -12(%r3)
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_get
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -16(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 11(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L199
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -24(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -28(%r3)
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_row
        nop
        ldo 12(%r30), %r30
        stw %r28 -> -40(%r3)
L201:
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -40(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L203
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -32(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 14(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L204
        nop
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo -1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        stw %r28 -> -32(%r3)
        b L205
        nop
L204:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -36(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 11(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L206
        nop
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -36(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        and %r29, %r28, %r28
        stw %r28 -> -32(%r3)
        b L207
        nop
L206:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L208
        nop
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -36(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r29, %r28, %r28
        stw %r28 -> -32(%r3)
        b L209
        nop
L208:
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -36(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        stw %r28 -> -32(%r3)
L209:
L207:
L205:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -32(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
L202:
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -28(%r3)
        b L201
        nop
L203:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L199:
        ldo 0(%r0), %r28
        stw %r28 -> -20(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L210
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        and %r29, %r28, %r28
        stw %r28 -> -20(%r3)
        b L211
        nop
L210:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L212
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r29, %r28, %r28
        stw %r28 -> -20(%r3)
        b L213
        nop
L212:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L214
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        stw %r28 -> -20(%r3)
        b L215
        nop
L214:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L216
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo -1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        stw %r28 -> -20(%r3)
        b L217
        nop
L216:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 6(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L218
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -20(%r3)
        b L219
        nop
L218:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 7(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L220
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -20(%r3)
        b L221
        nop
L220:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L222
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L224
        nop
        ldo 1(%r0), %r28
        stw %r28 -> -20(%r3)
L224:
        b L223
        nop
L222:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -20(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L226
        nop
        ldw -> %r28: -16(%r3)
        stw %r28 -> -20(%r3)
L226:
L223:
L221:
L219:
L217:
L215:
L213:
L211:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_run:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -36(%r30), %r30
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_check
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L228
        nop
        ldil L%g_VT_REFUSED, %r1
        ldo R%g_VT_REFUSED(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldil L%g_VT_REFUSED, %r1
        ldo R%g_VT_REFUSED(%r1), %r1
        stw %r28 -> 0(%r1)
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L228:
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_whose
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -8(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -12(%r3)
        ldw -> %r28: 8(%r3)
        stw %r28 -> -24(%r3)
L230:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L232
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -16(%r3)
        ldw -> %r28: -8(%r3)
        stw %r28 -> -28(%r3)
L233:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L235
        nop
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_work
        nop
        ldo 12(%r30), %r30
L234:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L233
        nop
L235:
        ldo 0(%r0), %r28
        stw %r28 -> -16(%r3)
        ldw -> %r28: -8(%r3)
        stw %r28 -> -32(%r3)
L236:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -32(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L238
        nop
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_at
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -20(%r3)
        ldw -> %r28: -20(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L239
        nop
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_get
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
L239:
L237:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L236
        nop
L238:
        ldo 0(%r0), %r28
        stw %r28 -> -16(%r3)
        ldw -> %r28: -8(%r3)
        stw %r28 -> -36(%r3)
L241:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -36(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L243
        nop
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_at
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -20(%r3)
        ldw -> %r28: -20(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L244
        nop
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
L244:
L242:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L241
        nop
L243:
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
L231:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L230
        nop
L232:
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_name:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L246
        nop
        ldil L%s_24, %r28
        ldo R%s_24(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L246:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L248
        nop
        ldil L%s_25, %r28
        ldo R%s_25(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L248:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L250
        nop
        ldil L%s_26, %r28
        ldo R%s_26(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L250:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L252
        nop
        ldil L%s_27, %r28
        ldo R%s_27(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L252:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L254
        nop
        ldil L%s_28, %r28
        ldo R%s_28(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L254:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L256
        nop
        ldil L%s_29, %r28
        ldo R%s_29(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L256:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 6(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L258
        nop
        ldil L%s_30, %r28
        ldo R%s_30(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L258:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 7(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L260
        nop
        ldil L%s_31, %r28
        ldo R%s_31(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L260:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L262
        nop
        ldil L%s_32, %r28
        ldo R%s_32(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L262:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 9(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L264
        nop
        ldil L%s_33, %r28
        ldo R%s_33(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L264:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L266
        nop
        ldil L%s_34, %r28
        ldo R%s_34(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L266:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 11(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L268
        nop
        ldil L%s_35, %r28
        ldo R%s_35(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L268:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L270
        nop
        ldil L%s_36, %r28
        ldo R%s_36(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L270:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 13(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L272
        nop
        ldil L%s_37, %r28
        ldo R%s_37(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L272:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 14(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L274
        nop
        ldil L%s_38, %r28
        ldo R%s_38(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L274:
        ldil L%s_39, %r28
        ldo R%s_39(%r28), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_vt_list:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -20(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -4(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -4(%r3)
        stw %r28 -> -20(%r3)
L276:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L278
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_at
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -12(%r3)
        ldw -> %r28: -12(%r3)
        ldw -> %r28: 0(%r28)
        stw %r28 -> -16(%r3)
        ldil L%s_40, %r28
        ldo R%s_40(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_4, %r28
        ldo R%s_4(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_name
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L279
        nop
        ldil L%s_41, %r28
        ldo R%s_41(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L283
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L283
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 14(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L283:
        comclr,<> %r28, %r0, %r0
        b L281
        nop
        ldil L%s_42, %r28
        ldo R%s_42(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
L281:
L279:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 11(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L284
        nop
        ldil L%s_43, %r28
        ldo R%s_43(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_putn
        nop
        ldo 4(%r30), %r30
L284:
        bl %r2, f_tm_nl
        nop
L277:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L276
        nop
L278:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_puts:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
L286:
        ldw -> %r28: 8(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L287
        nop
        ldw -> %r28: 8(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> 8(%r3)
        b L286
        nop
L287:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_nl:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo 13(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldo 10(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_say:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_nl
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_putn:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L288
        nop
        ldo 45(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: 8(%r3)
        sub %r0, %r28, %r28
        stw %r28 -> 8(%r3)
L288:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L290
        nop
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___div
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
L290:
        ldo 48(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mod
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_same:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
L292:
        ldw -> %r28: 12(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L294
        nop
        ldw -> %r28: 12(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldb -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L294:
        comclr,<> %r28, %r0, %r0
        b L293
        nop
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> 12(%r3)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> 8(%r3)
        b L292
        nop
L293:
        ldw -> %r28: 12(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldb -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_length:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
L295:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L296
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L295
        nop
L296:
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_pad:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -8(%r30), %r30
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_length
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: 8(%r3)
        stw %r28 -> -8(%r3)
L297:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L299
        nop
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
L298:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L297
        nop
L299:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_put:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L300
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L300:
        ldil L%b_CAB, %r28
        ldo R%b_CAB(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 24(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        stw %r28 -> 0(%r1)
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_find:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -12(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -12(%r3)
L302:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L304
        nop
        ldil L%b_CAB, %r28
        ldo R%b_CAB(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -8(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L305
        nop
        ldw -> %r28: -8(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L305:
L303:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L302
        nop
L304:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_run:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -4(%r30), %r30
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L307
        nop
        ldw -> %r28: 12(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_44, %r28
        ldo R%s_44(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L307:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        bl . + 8, %r2
        nop
        ldo 12(%r2), %r2
        bv %r0(%r28)
        nop
        ldo 4(%r30), %r30
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_hello:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldil L%s_45, %r28
        ldo R%s_45(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_0, %r28
        ldo R%s_0(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_22, %r28
        ldo R%s_22(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_primes:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -16(%r30), %r30
        ldil L%s_46, %r28
        ldo R%s_46(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldo 2(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 100(%r0), %r28
        stw %r28 -> -16(%r3)
L309:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L311
        nop
        ldo 2(%r0), %r28
        stw %r28 -> -8(%r3)
        ldo 1(%r0), %r28
        stw %r28 -> -12(%r3)
L312:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L313
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mod
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L314
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -12(%r3)
        b L313
        nop
L314:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L312
        nop
L313:
        ldw -> %r28: -12(%r3)
        comclr,<> %r28, %r0, %r0
        b L316
        nop
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
L316:
L310:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L309
        nop
L311:
        bl %r2, f_nl
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_fib:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -20(%r30), %r30
        ldil L%s_47, %r28
        ldo R%s_47(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 1(%r0), %r28
        stw %r28 -> -8(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -12(%r3)
        ldo 23(%r0), %r28
        stw %r28 -> -20(%r3)
L318:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L320
        nop
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        ldw -> %r28: -8(%r3)
        stw %r28 -> -4(%r3)
        ldw -> %r28: -16(%r3)
        stw %r28 -> -8(%r3)
L319:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L318
        nop
L320:
        bl %r2, f_nl
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_total:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -12(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 1(%r0), %r28
        stw %r28 -> -8(%r3)
        ldo 101(%r0), %r28
        stw %r28 -> -12(%r3)
L321:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L323
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
L322:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L321
        nop
L323:
        ldil L%s_48, %r28
        ldo R%s_48(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        bl %r2, f_nl
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_move:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L324
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L324:
        ldw -> %r28: 20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_move
        nop
        ldo 16(%r30), %r30
        ldil L%g_MOVES, %r1
        ldo R%g_MOVES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldil L%g_MOVES, %r1
        ldo R%g_MOVES(%r1), %r1
        stw %r28 -> 0(%r1)
        ldw -> %r28: 20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_move
        nop
        ldo 16(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_hanoi:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo 0(%r0), %r28
        ldil L%g_MOVES, %r1
        ldo R%g_MOVES(%r1), %r1
        stw %r28 -> 0(%r1)
        ldo 10(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_move
        nop
        ldo 16(%r30), %r30
        ldil L%s_49, %r28
        ldo R%s_49(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%g_MOVES, %r1
        ldo R%g_MOVES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_50, %r28
        ldo R%s_50(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_sort:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -28(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L326
        nop
        ldil L%s_51, %r28
        ldo R%s_51(%r28), %r28
        stw %r28 -> 8(%r3)
L326:
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_length
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 31(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L328
        nop
        ldo 31(%r0), %r28
        stw %r28 -> -4(%r3)
L328:
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -4(%r3)
        stw %r28 -> -20(%r3)
L330:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L332
        nop
        ldil L%b_WORK, %r28
        ldo R%b_WORK(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
L331:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L330
        nop
L332:
        ldil L%b_WORK, %r28
        ldo R%b_WORK(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -4(%r3)
        stw %r28 -> -24(%r3)
L333:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L335
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -12(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -28(%r3)
L336:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L338
        nop
        ldil L%b_WORK, %r28
        ldo R%b_WORK(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%b_WORK, %r28
        ldo R%b_WORK(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L339
        nop
        ldil L%b_WORK, %r28
        ldo R%b_WORK(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        stw %r28 -> -16(%r3)
        ldil L%b_WORK, %r28
        ldo R%b_WORK(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%b_WORK, %r28
        ldo R%b_WORK(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldil L%b_WORK, %r28
        ldo R%b_WORK(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
L339:
L337:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L336
        nop
L338:
L334:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L333
        nop
L335:
        ldil L%s_52, %r28
        ldo R%s_52(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%b_WORK, %r28
        ldo R%b_WORK(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_53, %r28
        ldo R%s_53(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_bits:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -16(%r30), %r30
        ldo 7(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo -6(%r0), %r28
        stw %r28 -> -8(%r3)
        ldo 12(%r0), %r28
        stw %r28 -> -12(%r3)
        ldil L%0x7530, %r28
        ldo 1328(%r28), %r28
        stw %r28 -> -16(%r3)
        ldil L%s_54, %r28
        ldo R%s_54(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_55, %r28
        ldo R%s_55(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_56, %r28
        ldo R%s_56(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___shl
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_57, %r28
        ldo R%s_57(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 9(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___shr
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_58, %r28
        ldo R%s_58(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___div
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_59, %r28
        ldo R%s_59(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mod
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_60, %r28
        ldo R%s_60(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_61, %r28
        ldo R%s_61(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -1(%r0), %r1
        xor %r28, %r1, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_22, %r28
        ldo R%s_22(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_echo:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_room:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -8(%r30), %r30
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L341
        nop
        ldil L%s_62, %r28
        ldo R%s_62(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L341:
        bl %r2, f_tm_largest
        nop
        stw %r28 -> -4(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L343
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_holds
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -8(%r3)
        ldil L%g_OWNER, %r1
        ldo R%g_OWNER(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_may
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L345
        nop
        ldil L%g_OWNER, %r1
        ldo R%g_OWNER(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_may
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -8(%r3)
L345:
L343:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 64(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L347
        nop
        ldil L%s_63, %r28
        ldo R%s_63(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L347:
        ldil L%s_64, %r28
        ldo R%s_64(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_66, %r28
        ldo R%s_66(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_hexin:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -16(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
L349:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L350
        nop
        bl %r2, f___getc
        nop
        stw %r28 -> -12(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L351
        nop
        b L349
        nop
L351:
        ldo -1(%r0), %r28
        stw %r28 -> -16(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 48(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L355
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 57(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,> %r29, %r1, %r28
        ldo 1(%r0), %r28
L355:
        comclr,<> %r28, %r0, %r0
        b L353
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 48(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L354
        nop
L353:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 97(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L358
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 102(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,> %r29, %r1, %r28
        ldo 1(%r0), %r28
L358:
        comclr,<> %r28, %r0, %r0
        b L356
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 87(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L357
        nop
L356:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 65(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L361
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 70(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,> %r29, %r1, %r28
        ldo 1(%r0), %r28
L361:
        comclr,<> %r28, %r0, %r0
        b L359
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 55(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L360
        nop
L359:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 46(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L362
        nop
        ldo -1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L362:
L360:
L357:
L354:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L364
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
L364:
        b L349
        nop
L350:
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_load:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -36(%r30), %r30
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L366
        nop
        bl %r2, f_room
        nop
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L366:
        ldo 40(%r0), %r28
        stw %r28 -> -4(%r3)
        ldil L%s_67, %r28
        ldo R%s_67(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
L368:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L369
        nop
        bl %r2, f_hexin
        nop
        stw %r28 -> -28(%r3)
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L370
        nop
        ldil L%s_68, %r28
        ldo R%s_68(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L370:
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L368
        nop
L369:
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -12(%r3)
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        stw %r28 -> -16(%r3)
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 79(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L372
        nop
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 77(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L372
        nop
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 83(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L372
        nop
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 65(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L372:
        stw %r28 -> -20(%r3)
        ldw -> %r28: -20(%r3)
        comclr,<> %r28, %r0, %r0
        b L373
        nop
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L373
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L373
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L373
        nop
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
L373:
        stw %r28 -> -20(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -24(%r3)
        ldw -> %r28: -20(%r3)
        comclr,<> %r28, %r0, %r0
        b L374
        nop
        ldil L%g_OWNER, %r1
        ldo R%g_OWNER(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        stw %r28 -> -24(%r3)
L374:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L376
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -32(%r3)
        ldw -> %r28: -4(%r3)
        stw %r28 -> -36(%r3)
L378:
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -36(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L380
        nop
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -32(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%b_HEADBUF, %r28
        ldo R%b_HEADBUF(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -32(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldb -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
L379:
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -32(%r3)
        b L378
        nop
L380:
L376:
L381:
        bl %r2, f_hexin
        nop
        stw %r28 -> -28(%r3)
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L383
        nop
        b L382
        nop
L383:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L387
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
L387:
        comclr,<> %r28, %r0, %r0
        b L385
        nop
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
L385:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L381
        nop
L382:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L390
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L390:
        comclr,<> %r28, %r0, %r0
        b L388
        nop
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L391
        nop
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_take
        nop
        ldo 4(%r30), %r30
L391:
        ldil L%s_69, %r28
        ldo R%s_69(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L388:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_lock
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 20(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 24(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 28(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%g_OWNER, %r1
        ldo R%g_OWNER(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldil L%g_OWNER, %r1
        ldo R%g_OWNER(%r1), %r1
        stw %r28 -> 0(%r1)
        ldil L%s_70, %r28
        ldo R%s_70(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_71, %r28
        ldo R%s_71(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_72, %r28
        ldo R%s_72(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_drop:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -20(%r30), %r30
        ldw -> %r28: 8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L393
        nop
        ldil L%s_73, %r28
        ldo R%s_73(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L393:
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L395
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_whose
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -8(%r3)
L395:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L397
        nop
        ldil L%s_74, %r28
        ldo R%s_74(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L397:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_leave
        nop
        ldo 4(%r30), %r30
        ldil L%b_CAB, %r28
        ldo R%b_CAB(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
L399:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L400
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -16(%r3)
        ldo 5(%r0), %r28
        stw %r28 -> -20(%r3)
L401:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L403
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
L402:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L401
        nop
L403:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 20(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L399
        nop
L400:
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        stw %r28 -> 0(%r1)
        ldil L%s_75, %r28
        ldo R%s_75(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_trial:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -24(%r30), %r30
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L404
        nop
        ldil L%s_76, %r28
        ldo R%s_76(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L404:
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 100(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        stw %r28 -> -4(%r3)
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1000(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        stw %r28 -> -8(%r3)
        ldo 8(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 64(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        stw %r28 -> -12(%r3)
        ldil L%s_77, %r28
        ldo R%s_77(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_list
        nop
        ldil L%s_78, %r28
        ldo R%s_78(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_whose
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_79, %r28
        ldo R%s_79(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 9(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_hand
        nop
        ldo 8(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_whose
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_80, %r28
        ldo R%s_80(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_81, %r28
        ldo R%s_81(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_free
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L406
        nop
        ldil L%s_82, %r28
        ldo R%s_82(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b L407
        nop
L406:
        ldil L%s_83, %r28
        ldo R%s_83(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
L407:
        ldil L%s_84, %r28
        ldo R%s_84(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_end_call
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_85, %r28
        ldo R%s_85(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_86, %r28
        ldo R%s_86(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -16(%r3)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -20(%r3)
        bl %r2, f_tm_largest
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_inside
        nop
        ldo 4(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 40(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -24(%r3)
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        bl %r2, f_tm_check
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_87, %r28
        ldo R%s_87(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x5d4e, %r28
        ldo 1358(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 229(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_leave
        nop
        ldo 4(%r30), %r30
        ldo 9(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_leave
        nop
        ldo 4(%r30), %r30
        ldil L%s_88, %r28
        ldo R%s_88(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_check
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_89, %r28
        ldo R%s_89(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_list
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_circuits:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -44(%r30), %r30
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L408
        nop
        ldil L%s_90, %r28
        ldo R%s_90(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L408:
        ldil L%s_91, %r28
        ldo R%s_91(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_new
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -4(%r3)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 6(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 6(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_run
        nop
        ldo 8(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_list
        nop
        ldo 4(%r30), %r30
        ldil L%s_92, %r28
        ldo R%s_92(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_get
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_93, %r28
        ldo R%s_93(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_get
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_22, %r28
        ldo R%s_22(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_run
        nop
        ldo 8(%r30), %r30
        ldil L%s_94, %r28
        ldo R%s_94(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_get
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_95, %r28
        ldo R%s_95(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_get
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_22, %r28
        ldo R%s_22(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_new
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -8(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 6(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_run
        nop
        ldo 8(%r30), %r30
        ldil L%s_96, %r28
        ldo R%s_96(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_get
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_22, %r28
        ldo R%s_22(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        stw %r28 -> -12(%r3)
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        stw %r28 -> -16(%r3)
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        stw %r28 -> -20(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -24(%r3)
        ldo 8(%r0), %r28
        stw %r28 -> -40(%r3)
L410:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -40(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L412
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 255(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stw %r28 -> 0(%r29)
L411:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -24(%r3)
        b L410
        nop
L412:
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_new
        nop
        ldo 8(%r30), %r30
        stw %r28 -> -28(%r3)
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 13(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_run
        nop
        ldo 8(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -32(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -24(%r3)
        ldo 8(%r0), %r28
        stw %r28 -> -44(%r3)
L413:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -44(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L415
        nop
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        xor %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L416
        nop
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -32(%r3)
L416:
L414:
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -24(%r3)
        b L413
        nop
L415:
        ldil L%s_97, %r28
        ldo R%s_97(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_98, %r28
        ldo R%s_98(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -20(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_99, %r28
        ldo R%s_99(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 28(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_22, %r28
        ldo R%s_22(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_100, %r28
        ldo R%s_100(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 9(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldil L%s_101, %r28
        ldo R%s_101(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_run
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L418
        nop
        ldil L%s_102, %r28
        ldo R%s_102(%r28), %r28
        b L419
        nop
L418:
        ldil L%s_103, %r28
        ldo R%s_103(%r28), %r28
L419:
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 6(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_set
        nop
        ldo 20(%r30), %r30
        ldil L%s_104, %r28
        ldo R%s_104(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_run
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L420
        nop
        ldil L%s_102, %r28
        ldo R%s_102(%r28), %r28
        b L421
        nop
L420:
        ldil L%s_103, %r28
        ldo R%s_103(%r28), %r28
L421:
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 8(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 2(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 3(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_give
        nop
        ldo 20(%r30), %r30
        stw %r28 -> -36(%r3)
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -36(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_put
        nop
        ldo 12(%r30), %r30
        ldil L%s_105, %r28
        ldo R%s_105(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -28(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_vt_run
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L422
        nop
        ldil L%s_102, %r28
        ldo R%s_102(%r28), %r28
        b L423
        nop
L422:
        ldil L%s_103, %r28
        ldo R%s_103(%r28), %r28
L423:
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 7(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_leave
        nop
        ldo 4(%r30), %r30
        ldo 8(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_leave
        nop
        ldo 4(%r30), %r30
        ldil L%s_106, %r28
        ldo R%s_106(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_check
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_107, %r28
        ldo R%s_107(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_listing:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -12(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -12(%r3)
L424:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L426
        nop
        ldil L%b_CAB, %r28
        ldo R%b_CAB(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        ldil L%s_40, %r28
        ldo R%s_40(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 10(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_pad
        nop
        ldo 8(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 6(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_pad
        nop
        ldo 8(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
L425:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L424
        nop
L426:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_selftest:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -12(%r30), %r30
        ldil L%s_108, %r28
        ldo R%s_108(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        stw %r28 -> -12(%r3)
L427:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L429
        nop
        ldil L%b_CAB, %r28
        ldo R%b_CAB(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 5(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        ldo -8(%r30), %r30
        stw %r29 -> 4(%r30)
        stw %r28 -> 0(%r30)
        bl %r2, f___mul
        nop
        ldo 8(%r30), %r30
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 16(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L432
        nop
        ldw -> %r28: -8(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_109, %r28
        ldo R%s_109(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L432:
        comclr,<> %r28, %r0, %r0
        b L430
        nop
        ldil L%s_40, %r28
        ldo R%s_40(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_pad
        nop
        ldo 8(%r30), %r30
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_110, %r28
        ldo R%s_110(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_run
        nop
        ldo 8(%r30), %r30
L430:
L428:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L427
        nop
L429:
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_readline:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -8(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -4(%r3)
L433:
        bl %r2, f___getc
        nop
        stw %r28 -> -8(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L435
        nop
        b L433
        nop
L435:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 13(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L437
        nop
        b L434
        nop
L437:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,= %r28, %r0, %r0
        b L441
        nop
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 127(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
L441:
        comclr,<> %r28, %r0, %r0
        b L439
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L442
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldo 8(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
        ldo 8(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
L442:
        b L433
        nop
L439:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L446
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 78(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
L446:
        comclr,<> %r28, %r0, %r0
        b L444
        nop
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
L444:
        b L433
        nop
L434:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        bl %r2, f_nl
        nop
        ldw -> %r28: -4(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_command:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldo -12(%r30), %r30
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        stw %r28 -> -4(%r3)
L447:
        ldw -> %r28: -4(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L449
        nop
        ldw -> %r28: -4(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L449:
        comclr,<> %r28, %r0, %r0
        b L448
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L447
        nop
L448:
        ldw -> %r28: -4(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L450
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
L452:
        ldw -> %r28: -4(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L453
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L452
        nop
L453:
L450:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L454
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L454:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_111, %r28
        ldo R%s_111(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L456
        nop
        ldil L%s_112, %r28
        ldo R%s_112(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_113, %r28
        ldo R%s_113(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_114, %r28
        ldo R%s_114(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_115, %r28
        ldo R%s_115(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_116, %r28
        ldo R%s_116(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_117, %r28
        ldo R%s_117(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_118, %r28
        ldo R%s_118(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_119, %r28
        ldo R%s_119(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_120, %r28
        ldo R%s_120(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_121, %r28
        ldo R%s_121(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_122, %r28
        ldo R%s_122(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_123, %r28
        ldo R%s_123(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_124, %r28
        ldo R%s_124(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L456:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_125, %r28
        ldo R%s_125(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L458
        nop
        bl %r2, f_listing
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L458:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_126, %r28
        ldo R%s_126(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L460
        nop
        bl %r2, f_selftest
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L460:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_127, %r28
        ldo R%s_127(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L462
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L462:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_128, %r28
        ldo R%s_128(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L464
        nop
        bl %r2, f_room
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L464:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_129, %r28
        ldo R%s_129(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L466
        nop
        bl %r2, f_load
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L466:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_130, %r28
        ldo R%s_130(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L468
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_drop
        nop
        ldo 4(%r30), %r30
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L468:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_131, %r28
        ldo R%s_131(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L470
        nop
        bl %r2, f_tm_list
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L470:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_132, %r28
        ldo R%s_132(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L472
        nop
        bl %r2, f_tm_check
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_107, %r28
        ldo R%s_107(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L472:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_133, %r28
        ldo R%s_133(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L474
        nop
        bl %r2, f_trial
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L474:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_134, %r28
        ldo R%s_134(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L476
        nop
        bl %r2, f_circuits
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L476:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_135, %r28
        ldo R%s_135(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,= %r28, %r0, %r0
        b L480
        nop
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_136, %r28
        ldo R%s_136(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
L480:
        comclr,<> %r28, %r0, %r0
        b L478
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -12(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L481
        nop
        ldil L%s_73, %r28
        ldo R%s_73(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b L482
        nop
L481:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_136, %r28
        ldo R%s_136(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L483
        nop
        ldil L%s_137, %r28
        ldo R%s_137(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_138, %r28
        ldo R%s_138(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 4(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_139, %r28
        ldo R%s_139(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 8(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b L484
        nop
L483:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L485
        nop
        ldil L%s_140, %r28
        ldo R%s_140(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b L486
        nop
L485:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 12(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
L486:
L484:
L482:
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L478:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        stw %r28 -> -8(%r3)
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_141, %r28
        ldo R%s_141(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L487
        nop
        ldw -> %r28: -4(%r3)
        stw %r28 -> -8(%r3)
L489:
        ldw -> %r28: -4(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L491
        nop
        ldw -> %r28: -4(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L491:
        comclr,<> %r28, %r0, %r0
        b L490
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L489
        nop
L490:
        ldw -> %r28: -4(%r3)
        ldb -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 32(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L492
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
L492:
L487:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_find
        nop
        ldo 4(%r30), %r30
        stw %r28 -> -12(%r3)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L494
        nop
        ldil L%s_142, %r28
        ldo R%s_142(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L494:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_run
        nop
        ldo 8(%r30), %r30
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
f_main:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldil L%s_143, %r28
        ldo R%s_143(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_144, %r28
        ldo R%s_144(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_145, %r28
        ldo R%s_145(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_146, %r28
        ldo R%s_146(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_147, %r28
        ldo R%s_147(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_144, %r28
        ldo R%s_144(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_148, %r28
        ldo R%s_148(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_149, %r28
        ldo R%s_149(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_150, %r28
        ldo R%s_150(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_151, %r28
        ldo R%s_151(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_152, %r28
        ldo R%s_152(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%f_hello, %r28
        ldo R%f_hello(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_153, %r28
        ldo R%s_153(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_151, %r28
        ldo R%s_151(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_154, %r28
        ldo R%s_154(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%f_primes, %r28
        ldo R%f_primes(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_155, %r28
        ldo R%s_155(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_151, %r28
        ldo R%s_151(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_156, %r28
        ldo R%s_156(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%f_fib, %r28
        ldo R%f_fib(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_157, %r28
        ldo R%s_157(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_151, %r28
        ldo R%s_151(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_158, %r28
        ldo R%s_158(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%f_total, %r28
        ldo R%f_total(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_159, %r28
        ldo R%s_159(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_151, %r28
        ldo R%s_151(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_160, %r28
        ldo R%s_160(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%f_hanoi, %r28
        ldo R%f_hanoi(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_161, %r28
        ldo R%s_161(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_151, %r28
        ldo R%s_151(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_162, %r28
        ldo R%s_162(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%f_sort, %r28
        ldo R%f_sort(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_163, %r28
        ldo R%s_163(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_151, %r28
        ldo R%s_151(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_164, %r28
        ldo R%s_164(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%f_bits, %r28
        ldo R%f_bits(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_109, %r28
        ldo R%s_109(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_151, %r28
        ldo R%s_151(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_165, %r28
        ldo R%s_165(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%f_echo, %r28
        ldo R%f_echo(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        bl %r2, f_nl
        nop
        ldil L%b_SLOTS, %r28
        ldo R%b_SLOTS(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x40000, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_start
        nop
        ldo 8(%r30), %r30
        ldil L%s_166, %r28
        ldo R%s_166(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_0, %r28
        ldo R%s_0(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_167, %r28
        ldo R%s_167(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%g_COUNT, %r1
        ldo R%g_COUNT(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_168, %r28
        ldo R%s_168(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_169, %r28
        ldo R%s_169(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%g_TM_BYTES, %r1
        ldo R%g_TM_BYTES(%r1), %r1
        ldw -> %r28: 0(%r1)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_170, %r28
        ldo R%s_170(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        bl %r2, f_selftest
        nop
L496:
        ldil L%s_171, %r28
        ldo R%s_171(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_readline
        nop
        bl %r2, f_command
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L498
        nop
        b L497
        nop
L498:
        b L496
        nop
L497:
        ldil L%s_172, %r28
        ldo R%s_172(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b halted
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
        .balign 8
s_0:
        .ascii "PA-RISC (HP 9000 B160L)"; .byte 0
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
