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
f_puts:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
L158:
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
        b L159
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
        b L158
        nop
L159:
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
        b L160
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
L160:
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
        b L162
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
L162:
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
L164:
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
        b L166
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
L166:
        comclr,<> %r28, %r0, %r0
        b L165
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
        b L164
        nop
L165:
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
L167:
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
        b L168
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L167
        nop
L168:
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
L169:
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
        b L171
        nop
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
L170:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L169
        nop
L171:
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
        b L172
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L172:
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
L174:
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
        b L176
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
        b L177
        nop
        ldw -> %r28: -8(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L177:
L175:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L174
        nop
L176:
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
        b L179
        nop
        ldw -> %r28: 12(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_24, %r28
        ldo R%s_24(%r28), %r28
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
L179:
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
        ldil L%s_25, %r28
        ldo R%s_25(%r28), %r28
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
        ldil L%s_26, %r28
        ldo R%s_26(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldo 2(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 100(%r0), %r28
        stw %r28 -> -16(%r3)
L181:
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
        b L183
        nop
        ldo 2(%r0), %r28
        stw %r28 -> -8(%r3)
        ldo 1(%r0), %r28
        stw %r28 -> -12(%r3)
L184:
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
        b L185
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
        b L186
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -12(%r3)
        b L185
        nop
L186:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L184
        nop
L185:
        ldw -> %r28: -12(%r3)
        comclr,<> %r28, %r0, %r0
        b L188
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
L188:
L182:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L181
        nop
L183:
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
        ldil L%s_27, %r28
        ldo R%s_27(%r28), %r28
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
L190:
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
        b L192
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
L191:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L190
        nop
L192:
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
L193:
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
        b L195
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
L194:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L193
        nop
L195:
        ldil L%s_28, %r28
        ldo R%s_28(%r28), %r28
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
        b L196
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L196:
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
        ldil L%s_29, %r28
        ldo R%s_29(%r28), %r28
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
        ldil L%s_30, %r28
        ldo R%s_30(%r28), %r28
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
        b L198
        nop
        ldil L%s_31, %r28
        ldo R%s_31(%r28), %r28
        stw %r28 -> 8(%r3)
L198:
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
        b L200
        nop
        ldo 31(%r0), %r28
        stw %r28 -> -4(%r3)
L200:
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -4(%r3)
        stw %r28 -> -20(%r3)
L202:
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
        b L204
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
L203:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L202
        nop
L204:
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
L205:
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
        b L207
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
L208:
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
        b L210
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
        b L211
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
L211:
L209:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L208
        nop
L210:
L206:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L205
        nop
L207:
        ldil L%s_32, %r28
        ldo R%s_32(%r28), %r28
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
        ldil L%s_33, %r28
        ldo R%s_33(%r28), %r28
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
        ldil L%s_34, %r28
        ldo R%s_34(%r28), %r28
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
        ldil L%s_35, %r28
        ldo R%s_35(%r28), %r28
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
        ldil L%s_36, %r28
        ldo R%s_36(%r28), %r28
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
        ldil L%s_37, %r28
        ldo R%s_37(%r28), %r28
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
        ldil L%s_38, %r28
        ldo R%s_38(%r28), %r28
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
        ldil L%s_39, %r28
        ldo R%s_39(%r28), %r28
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
        ldil L%s_40, %r28
        ldo R%s_40(%r28), %r28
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
        ldil L%s_41, %r28
        ldo R%s_41(%r28), %r28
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
        b L213
        nop
        ldil L%s_42, %r28
        ldo R%s_42(%r28), %r28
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
L213:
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
        b L215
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
        b L217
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
L217:
L215:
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
        b L219
        nop
        ldil L%s_43, %r28
        ldo R%s_43(%r28), %r28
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
L219:
        ldil L%s_44, %r28
        ldo R%s_44(%r28), %r28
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
        ldil L%s_45, %r28
        ldo R%s_45(%r28), %r28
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
        ldil L%s_46, %r28
        ldo R%s_46(%r28), %r28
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
L221:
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
        b L222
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
        b L223
        nop
        b L221
        nop
L223:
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
        b L227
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
L227:
        comclr,<> %r28, %r0, %r0
        b L225
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 48(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L226
        nop
L225:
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
        b L230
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
L230:
        comclr,<> %r28, %r0, %r0
        b L228
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 87(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L229
        nop
L228:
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
        b L233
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
L233:
        comclr,<> %r28, %r0, %r0
        b L231
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 55(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L232
        nop
L231:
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
        b L234
        nop
        ldo -1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L234:
L232:
L229:
L226:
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
        b L236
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
L236:
        b L221
        nop
L222:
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
        b L238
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
L238:
        ldo 40(%r0), %r28
        stw %r28 -> -4(%r3)
        ldil L%s_47, %r28
        ldo R%s_47(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
L240:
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
        b L241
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
        b L242
        nop
        ldil L%s_48, %r28
        ldo R%s_48(%r28), %r28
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
L242:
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
        b L240
        nop
L241:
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
        b L244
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
        b L244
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
        b L244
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
L244:
        stw %r28 -> -20(%r3)
        ldw -> %r28: -20(%r3)
        comclr,<> %r28, %r0, %r0
        b L245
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
        b L245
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
        b L245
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
        b L245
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
L245:
        stw %r28 -> -20(%r3)
        ldo 0(%r0), %r28
        stw %r28 -> -24(%r3)
        ldw -> %r28: -20(%r3)
        comclr,<> %r28, %r0, %r0
        b L246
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
L246:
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
        b L248
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -32(%r3)
        ldw -> %r28: -4(%r3)
        stw %r28 -> -36(%r3)
L250:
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
        b L252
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
L251:
        ldw -> %r28: -32(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -32(%r3)
        b L250
        nop
L252:
L248:
L253:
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
        b L255
        nop
        b L254
        nop
L255:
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
        b L259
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
L259:
        comclr,<> %r28, %r0, %r0
        b L257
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
L257:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L253
        nop
L254:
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
        b L262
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
L262:
        comclr,<> %r28, %r0, %r0
        b L260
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
        b L263
        nop
        ldw -> %r28: -24(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_tm_take
        nop
        ldo 4(%r30), %r30
L263:
        ldil L%s_49, %r28
        ldo R%s_49(%r28), %r28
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
L260:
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
        ldil L%s_50, %r28
        ldo R%s_50(%r28), %r28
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
        ldil L%s_51, %r28
        ldo R%s_51(%r28), %r28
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
        ldil L%s_52, %r28
        ldo R%s_52(%r28), %r28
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
        b L265
        nop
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
L265:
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
        b L267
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
L267:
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
        b L269
        nop
        ldil L%s_54, %r28
        ldo R%s_54(%r28), %r28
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
L269:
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
L271:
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
        b L272
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -16(%r3)
        ldo 5(%r0), %r28
        stw %r28 -> -20(%r3)
L273:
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
        b L275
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
L274:
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L273
        nop
L275:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 20(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L271
        nop
L272:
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
        ldil L%s_55, %r28
        ldo R%s_55(%r28), %r28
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
        b L276
        nop
        ldil L%s_56, %r28
        ldo R%s_56(%r28), %r28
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
L276:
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
        ldil L%s_57, %r28
        ldo R%s_57(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        bl %r2, f_tm_list
        nop
        ldil L%s_58, %r28
        ldo R%s_58(%r28), %r28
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
        ldil L%s_59, %r28
        ldo R%s_59(%r28), %r28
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
        ldil L%s_60, %r28
        ldo R%s_60(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_61, %r28
        ldo R%s_61(%r28), %r28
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
        b L278
        nop
        ldil L%s_62, %r28
        ldo R%s_62(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b L279
        nop
L278:
        ldil L%s_63, %r28
        ldo R%s_63(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
L279:
        ldil L%s_64, %r28
        ldo R%s_64(%r28), %r28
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
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_66, %r28
        ldo R%s_66(%r28), %r28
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
        ldil L%s_67, %r28
        ldo R%s_67(%r28), %r28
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
        ldil L%s_68, %r28
        ldo R%s_68(%r28), %r28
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
        ldil L%s_69, %r28
        ldo R%s_69(%r28), %r28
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
L280:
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
        b L282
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
        ldil L%s_70, %r28
        ldo R%s_70(%r28), %r28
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
L281:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L280
        nop
L282:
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
        ldil L%s_71, %r28
        ldo R%s_71(%r28), %r28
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
L283:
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
        b L285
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
        b L288
        nop
        ldw -> %r28: -8(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_72, %r28
        ldo R%s_72(%r28), %r28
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
L288:
        comclr,<> %r28, %r0, %r0
        b L286
        nop
        ldil L%s_70, %r28
        ldo R%s_70(%r28), %r28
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
        ldil L%s_73, %r28
        ldo R%s_73(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_run
        nop
        ldo 8(%r30), %r30
L286:
L284:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L283
        nop
L285:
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
L289:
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
        b L291
        nop
        b L289
        nop
L291:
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
        b L293
        nop
        b L290
        nop
L293:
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
        b L297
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
L297:
        comclr,<> %r28, %r0, %r0
        b L295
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
        b L298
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
L298:
        b L289
        nop
L295:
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
        b L302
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
L302:
        comclr,<> %r28, %r0, %r0
        b L300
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
L300:
        b L289
        nop
L290:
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
L303:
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
        b L305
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
L305:
        comclr,<> %r28, %r0, %r0
        b L304
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L303
        nop
L304:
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
        b L306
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
L308:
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
        b L309
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L308
        nop
L309:
L306:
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
        b L310
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L310:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_74, %r28
        ldo R%s_74(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L312
        nop
        ldil L%s_75, %r28
        ldo R%s_75(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_76, %r28
        ldo R%s_76(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_77, %r28
        ldo R%s_77(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_78, %r28
        ldo R%s_78(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_79, %r28
        ldo R%s_79(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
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
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_82, %r28
        ldo R%s_82(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_83, %r28
        ldo R%s_83(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_84, %r28
        ldo R%s_84(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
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
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L312:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_87, %r28
        ldo R%s_87(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L314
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
L314:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_88, %r28
        ldo R%s_88(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L316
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
L316:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_89, %r28
        ldo R%s_89(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L318
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L318:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_90, %r28
        ldo R%s_90(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L320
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
L320:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_91, %r28
        ldo R%s_91(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L322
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
L322:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_92, %r28
        ldo R%s_92(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L324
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
L324:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_93, %r28
        ldo R%s_93(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L326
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
L326:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_94, %r28
        ldo R%s_94(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L328
        nop
        bl %r2, f_tm_check
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_95, %r28
        ldo R%s_95(%r28), %r28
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
L328:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_96, %r28
        ldo R%s_96(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L330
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
L330:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_97, %r28
        ldo R%s_97(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,= %r28, %r0, %r0
        b L334
        nop
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_98, %r28
        ldo R%s_98(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
L334:
        comclr,<> %r28, %r0, %r0
        b L332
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
        b L335
        nop
        ldil L%s_53, %r28
        ldo R%s_53(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b L336
        nop
L335:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_98, %r28
        ldo R%s_98(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L337
        nop
        ldil L%s_99, %r28
        ldo R%s_99(%r28), %r28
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
        ldil L%s_100, %r28
        ldo R%s_100(%r28), %r28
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
        ldil L%s_101, %r28
        ldo R%s_101(%r28), %r28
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
        b L338
        nop
L337:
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
        b L339
        nop
        ldil L%s_102, %r28
        ldo R%s_102(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b L340
        nop
L339:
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
L340:
L338:
L336:
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L332:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        stw %r28 -> -8(%r3)
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_103, %r28
        ldo R%s_103(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L341
        nop
        ldw -> %r28: -4(%r3)
        stw %r28 -> -8(%r3)
L343:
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
        b L345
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
L345:
        comclr,<> %r28, %r0, %r0
        b L344
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L343
        nop
L344:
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
        b L346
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
L346:
L341:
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
        b L348
        nop
        ldil L%s_104, %r28
        ldo R%s_104(%r28), %r28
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
L348:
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
        ldil L%s_105, %r28
        ldo R%s_105(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_106, %r28
        ldo R%s_106(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_107, %r28
        ldo R%s_107(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_108, %r28
        ldo R%s_108(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_109, %r28
        ldo R%s_109(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_106, %r28
        ldo R%s_106(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_110, %r28
        ldo R%s_110(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_111, %r28
        ldo R%s_111(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_112, %r28
        ldo R%s_112(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_113, %r28
        ldo R%s_113(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_114, %r28
        ldo R%s_114(%r28), %r28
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
        ldil L%s_115, %r28
        ldo R%s_115(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_113, %r28
        ldo R%s_113(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_116, %r28
        ldo R%s_116(%r28), %r28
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
        ldil L%s_117, %r28
        ldo R%s_117(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_113, %r28
        ldo R%s_113(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_118, %r28
        ldo R%s_118(%r28), %r28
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
        ldil L%s_119, %r28
        ldo R%s_119(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_113, %r28
        ldo R%s_113(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_120, %r28
        ldo R%s_120(%r28), %r28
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
        ldil L%s_121, %r28
        ldo R%s_121(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_113, %r28
        ldo R%s_113(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_122, %r28
        ldo R%s_122(%r28), %r28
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
        ldil L%s_123, %r28
        ldo R%s_123(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_113, %r28
        ldo R%s_113(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_124, %r28
        ldo R%s_124(%r28), %r28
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
        ldil L%s_125, %r28
        ldo R%s_125(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_113, %r28
        ldo R%s_113(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_126, %r28
        ldo R%s_126(%r28), %r28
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
        ldil L%s_72, %r28
        ldo R%s_72(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_113, %r28
        ldo R%s_113(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_127, %r28
        ldo R%s_127(%r28), %r28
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
        ldil L%s_128, %r28
        ldo R%s_128(%r28), %r28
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
        ldil L%s_129, %r28
        ldo R%s_129(%r28), %r28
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
        ldil L%s_130, %r28
        ldo R%s_130(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_131, %r28
        ldo R%s_131(%r28), %r28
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
        ldil L%s_132, %r28
        ldo R%s_132(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        bl %r2, f_selftest
        nop
L350:
        ldil L%s_133, %r28
        ldo R%s_133(%r28), %r28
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
        b L352
        nop
        b L351
        nop
L352:
        b L350
        nop
L351:
        ldil L%s_134, %r28
        ldo R%s_134(%r28), %r28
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
