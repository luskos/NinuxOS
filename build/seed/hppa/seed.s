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
f_puts:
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
        b L24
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
L24:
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
        b L26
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
L26:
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
L28:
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
        b L30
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
L30:
        comclr,<> %r28, %r0, %r0
        b L29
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
        b L28
        nop
L29:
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
L31:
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
        b L32
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L31
        nop
L32:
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
L33:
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
        b L35
        nop
        ldo 32(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f___putc
        nop
        ldo 4(%r30), %r30
L34:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L33
        nop
L35:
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
        b L36
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L36:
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
L38:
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
        b L40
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
        b L41
        nop
        ldw -> %r28: -8(%r3)
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L41:
L39:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L38
        nop
L40:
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
        b L43
        nop
        ldw -> %r28: 12(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%s_1, %r28
        ldo R%s_1(%r28), %r28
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
L43:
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
        ldil L%s_2, %r28
        ldo R%s_2(%r28), %r28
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
        ldil L%s_3, %r28
        ldo R%s_3(%r28), %r28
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
        ldil L%s_4, %r28
        ldo R%s_4(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldo 2(%r0), %r28
        stw %r28 -> -4(%r3)
        ldo 100(%r0), %r28
        stw %r28 -> -16(%r3)
L45:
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
        b L47
        nop
        ldo 2(%r0), %r28
        stw %r28 -> -8(%r3)
        ldo 1(%r0), %r28
        stw %r28 -> -12(%r3)
L48:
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
        b L49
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
        b L50
        nop
        ldo 0(%r0), %r28
        stw %r28 -> -12(%r3)
        b L49
        nop
L50:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L48
        nop
L49:
        ldw -> %r28: -12(%r3)
        comclr,<> %r28, %r0, %r0
        b L52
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
L52:
L46:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L45
        nop
L47:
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
        ldil L%s_5, %r28
        ldo R%s_5(%r28), %r28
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
L54:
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
        b L56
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
L55:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L54
        nop
L56:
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
L57:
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
        b L59
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
L58:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L57
        nop
L59:
        ldil L%s_6, %r28
        ldo R%s_6(%r28), %r28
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
        b L60
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L60:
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
        ldil L%s_7, %r28
        ldo R%s_7(%r28), %r28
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
        ldil L%s_8, %r28
        ldo R%s_8(%r28), %r28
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
        b L62
        nop
        ldil L%s_9, %r28
        ldo R%s_9(%r28), %r28
        stw %r28 -> 8(%r3)
L62:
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
        b L64
        nop
        ldo 31(%r0), %r28
        stw %r28 -> -4(%r3)
L64:
        ldo 0(%r0), %r28
        stw %r28 -> -8(%r3)
        ldw -> %r28: -4(%r3)
        stw %r28 -> -20(%r3)
L66:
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
        b L68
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
L67:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L66
        nop
L68:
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
L69:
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
        b L71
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
L72:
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
        b L74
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
        b L75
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
L75:
L73:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L72
        nop
L74:
L70:
        ldw -> %r28: -8(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -8(%r3)
        b L69
        nop
L71:
        ldil L%s_10, %r28
        ldo R%s_10(%r28), %r28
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
        ldil L%s_11, %r28
        ldo R%s_11(%r28), %r28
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
        ldil L%s_12, %r28
        ldo R%s_12(%r28), %r28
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
        ldil L%s_13, %r28
        ldo R%s_13(%r28), %r28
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
        ldil L%s_14, %r28
        ldo R%s_14(%r28), %r28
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
        ldil L%s_15, %r28
        ldo R%s_15(%r28), %r28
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
        ldil L%s_16, %r28
        ldo R%s_16(%r28), %r28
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
        ldil L%s_17, %r28
        ldo R%s_17(%r28), %r28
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
        ldil L%s_18, %r28
        ldo R%s_18(%r28), %r28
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
        ldil L%s_19, %r28
        ldo R%s_19(%r28), %r28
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
        ldil L%s_3, %r28
        ldo R%s_3(%r28), %r28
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
f_free_place:
        ldo -8(%r30), %r30
        or %r2, %r0, %r1
        stw %r1 -> 4(%r30)
        stw %r3 -> 0(%r30)
        or %r30, %r0, %r3
        ldil L%b_SLOTS, %r28
        ldo R%b_SLOTS(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%g_USED, %r1
        ldo R%g_USED(%r1), %r1
        ldw -> %r28: 0(%r1)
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
        ldil L%0x40000, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 256(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L77
        nop
        ldil L%s_20, %r28
        ldo R%s_20(%r28), %r28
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
L77:
        ldil L%s_21, %r28
        ldo R%s_21(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        bl %r2, f_free_place
        nop
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_22, %r28
        ldo R%s_22(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldil L%b_SLOTS, %r28
        ldo R%b_SLOTS(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x40000, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_free_place
        nop
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_23, %r28
        ldo R%s_23(%r28), %r28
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
L79:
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
        b L80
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
        b L81
        nop
        b L79
        nop
L81:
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
        b L85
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
L85:
        comclr,<> %r28, %r0, %r0
        b L83
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 48(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L84
        nop
L83:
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
        b L88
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
L88:
        comclr,<> %r28, %r0, %r0
        b L86
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 87(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L87
        nop
L86:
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
        b L91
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
L91:
        comclr,<> %r28, %r0, %r0
        b L89
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 55(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        stw %r28 -> -16(%r3)
        b L90
        nop
L89:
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
        b L92
        nop
        ldo -1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L92:
L90:
L87:
L84:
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
        b L94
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
L94:
        b L79
        nop
L80:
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
        ldo -28(%r30), %r30
        ldil L%0x40000, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 256(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L96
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
L96:
        bl %r2, f_free_place
        nop
        stw %r28 -> -4(%r3)
        ldo 40(%r0), %r28
        stw %r28 -> -8(%r3)
        ldil L%s_24, %r28
        ldo R%s_24(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldo 0(%r0), %r28
        stw %r28 -> -12(%r3)
L98:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,>= %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L99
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
        b L100
        nop
        ldil L%s_25, %r28
        ldo R%s_25(%r28), %r28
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
L100:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L98
        nop
L99:
        ldw -> %r28: -4(%r3)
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
        stw %r28 -> -16(%r3)
        ldw -> %r28: -4(%r3)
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
        stw %r28 -> -20(%r3)
        ldw -> %r28: -4(%r3)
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
        b L102
        nop
        ldw -> %r28: -4(%r3)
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
        b L102
        nop
        ldw -> %r28: -4(%r3)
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
        b L102
        nop
        ldw -> %r28: -4(%r3)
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
        comclr,<> %r28, %r0, %r0
        b L102
        nop
        ldw -> %r28: -4(%r3)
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
L102:
        stw %r28 -> -24(%r3)
        ldw -> %r28: -24(%r3)
        comclr,<> %r28, %r0, %r0
        b L103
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
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,<> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L103
        nop
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -8(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L103
        nop
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,< %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L103
        nop
        ldw -> %r28: -20(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%b_SLOTS, %r28
        ldo R%b_SLOTS(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%0x40000, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -4(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,> %r29, %r1, %r28
        ldo 1(%r0), %r28
        comclr,<> %r28, %r0, %r0
        b L103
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
L103:
        stw %r28 -> -24(%r3)
L104:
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
        b L106
        nop
        b L105
        nop
L106:
        ldw -> %r28: -24(%r3)
        comclr,<> %r28, %r0, %r0
        b L110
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
L110:
        comclr,<> %r28, %r0, %r0
        b L108
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -28(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
L108:
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L104
        nop
L105:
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
        b L113
        nop
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -16(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        or %r28, %r0, %r1
        comclr,= %r29, %r1, %r28
        ldo 1(%r0), %r28
L113:
        comclr,<> %r28, %r0, %r0
        b L111
        nop
        ldil L%s_26, %r28
        ldo R%s_26(%r28), %r28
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
L111:
L114:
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
        b L115
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -12(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        stb %r28 -> 0(%r29)
        ldw -> %r28: -12(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -12(%r3)
        b L114
        nop
L115:
        ldw -> %r28: -4(%r3)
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
        ldw -> %r28: -4(%r3)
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
        ldw -> %r28: -4(%r3)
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
        ldw -> %r28: -4(%r3)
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
        ldw -> %r28: -4(%r3)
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
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldw -> %r28: -20(%r3)
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%b_SLOTS, %r28
        ldo R%b_SLOTS(%r28), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        sub %r29, %r28, %r28
        ldil L%g_USED, %r1
        ldo R%g_USED(%r1), %r1
        stw %r28 -> 0(%r1)
        ldil L%s_27, %r28
        ldo R%s_27(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -4(%r3)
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
        ldil L%s_28, %r28
        ldo R%s_28(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_puts
        nop
        ldo 4(%r30), %r30
        ldw -> %r28: -16(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_putn
        nop
        ldo 4(%r30), %r30
        ldil L%s_29, %r28
        ldo R%s_29(%r28), %r28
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
L116:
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
        b L118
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
        ldil L%s_30, %r28
        ldo R%s_30(%r28), %r28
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
L117:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L116
        nop
L118:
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
        ldil L%s_31, %r28
        ldo R%s_31(%r28), %r28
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
L119:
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
        b L121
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
        b L124
        nop
        ldw -> %r28: -8(%r3)
        ldw -> %r28: 0(%r28)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_32, %r28
        ldo R%s_32(%r28), %r28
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
L124:
        comclr,<> %r28, %r0, %r0
        b L122
        nop
        ldil L%s_30, %r28
        ldo R%s_30(%r28), %r28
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
        ldil L%s_33, %r28
        ldo R%s_33(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_run
        nop
        ldo 8(%r30), %r30
L122:
L120:
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L119
        nop
L121:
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
L125:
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
        b L127
        nop
        b L125
        nop
L127:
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
        b L129
        nop
        b L126
        nop
L129:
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
        b L133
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
L133:
        comclr,<> %r28, %r0, %r0
        b L131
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
        b L134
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
L134:
        b L125
        nop
L131:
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
        b L138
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
L138:
        comclr,<> %r28, %r0, %r0
        b L136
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
L136:
        b L125
        nop
L126:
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
L139:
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
        b L141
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
L141:
        comclr,<> %r28, %r0, %r0
        b L140
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L139
        nop
L140:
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
        b L142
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
L144:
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
        b L145
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L144
        nop
L145:
L142:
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
        b L146
        nop
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L146:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_34, %r28
        ldo R%s_34(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L148
        nop
        ldil L%s_35, %r28
        ldo R%s_35(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_36, %r28
        ldo R%s_36(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_37, %r28
        ldo R%s_37(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_38, %r28
        ldo R%s_38(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_39, %r28
        ldo R%s_39(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_40, %r28
        ldo R%s_40(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_41, %r28
        ldo R%s_41(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        ldil L%s_42, %r28
        ldo R%s_42(%r28), %r28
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
L148:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_43, %r28
        ldo R%s_43(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L150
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
L150:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_44, %r28
        ldo R%s_44(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L152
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
L152:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_45, %r28
        ldo R%s_45(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L154
        nop
        ldo 0(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L154:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_46, %r28
        ldo R%s_46(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L156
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
L156:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_47, %r28
        ldo R%s_47(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L158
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
L158:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_48, %r28
        ldo R%s_48(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,= %r28, %r0, %r0
        b L162
        nop
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_49, %r28
        ldo R%s_49(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
L162:
        comclr,<> %r28, %r0, %r0
        b L160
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
        b L163
        nop
        ldil L%s_50, %r28
        ldo R%s_50(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b L164
        nop
L163:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_49, %r28
        ldo R%s_49(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L165
        nop
        ldil L%s_51, %r28
        ldo R%s_51(%r28), %r28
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
        ldil L%s_52, %r28
        ldo R%s_52(%r28), %r28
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
        ldil L%s_53, %r28
        ldo R%s_53(%r28), %r28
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
        b L166
        nop
L165:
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
        b L167
        nop
        ldil L%s_54, %r28
        ldo R%s_54(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        b L168
        nop
L167:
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
L168:
L166:
L164:
        ldo 1(%r0), %r28
        or %r3, %r0, %r30
        ldw -> %r3: 0(%r30)
        ldw -> %r1: 4(%r30)
        or %r1, %r0, %r2
        ldo 8(%r30), %r30
        bv %r0(%r2)
        nop
L160:
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        stw %r28 -> -8(%r3)
        ldil L%b_LINE, %r28
        ldo R%b_LINE(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_55, %r28
        ldo R%s_55(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_same
        nop
        ldo 8(%r30), %r30
        comclr,<> %r28, %r0, %r0
        b L169
        nop
        ldw -> %r28: -4(%r3)
        stw %r28 -> -8(%r3)
L171:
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
        b L173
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
L173:
        comclr,<> %r28, %r0, %r0
        b L172
        nop
        ldw -> %r28: -4(%r3)
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 1(%r0), %r28
        ldw -> %r29: 0(%r30)
        ldo 4(%r30), %r30
        add %r29, %r28, %r28
        stw %r28 -> -4(%r3)
        b L171
        nop
L172:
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
        b L174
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
L174:
L169:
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
        b L176
        nop
        ldil L%s_56, %r28
        ldo R%s_56(%r28), %r28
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
L176:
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
        ldil L%s_57, %r28
        ldo R%s_57(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_58, %r28
        ldo R%s_58(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_59, %r28
        ldo R%s_59(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_60, %r28
        ldo R%s_60(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_61, %r28
        ldo R%s_61(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_58, %r28
        ldo R%s_58(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_62, %r28
        ldo R%s_62(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_63, %r28
        ldo R%s_63(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldo 0(%r0), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_put
        nop
        ldo 20(%r30), %r30
        ldil L%s_64, %r28
        ldo R%s_64(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_66, %r28
        ldo R%s_66(%r28), %r28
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
        ldil L%s_67, %r28
        ldo R%s_67(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_68, %r28
        ldo R%s_68(%r28), %r28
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
        ldil L%s_69, %r28
        ldo R%s_69(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_70, %r28
        ldo R%s_70(%r28), %r28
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
        ldil L%s_71, %r28
        ldo R%s_71(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_72, %r28
        ldo R%s_72(%r28), %r28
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
        ldil L%s_73, %r28
        ldo R%s_73(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_74, %r28
        ldo R%s_74(%r28), %r28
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
        ldil L%s_75, %r28
        ldo R%s_75(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_76, %r28
        ldo R%s_76(%r28), %r28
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
        ldil L%s_77, %r28
        ldo R%s_77(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_78, %r28
        ldo R%s_78(%r28), %r28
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
        ldil L%s_32, %r28
        ldo R%s_32(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_65, %r28
        ldo R%s_65(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        ldil L%s_79, %r28
        ldo R%s_79(%r28), %r28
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
        ldil L%s_80, %r28
        ldo R%s_80(%r28), %r28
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
        ldil L%s_81, %r28
        ldo R%s_81(%r28), %r28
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
        ldil L%s_82, %r28
        ldo R%s_82(%r28), %r28
        ldo -4(%r30), %r30
        stw %r28 -> 0(%r30)
        bl %r2, f_say
        nop
        ldo 4(%r30), %r30
        bl %r2, f_selftest
        nop
L178:
        ldil L%s_83, %r28
        ldo R%s_83(%r28), %r28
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
        b L180
        nop
        b L179
        nop
L180:
        b L178
        nop
L179:
        ldil L%s_84, %r28
        ldo R%s_84(%r28), %r28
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
