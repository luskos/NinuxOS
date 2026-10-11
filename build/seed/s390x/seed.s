# Seed.asmo for s390x (IBM Z)
# written by py2asm for many machines (pyton/py2many.py), in the syntax of GNU as.
# The bytes of the image were packed by the same back that wrote this text.

        .text
boot:
        sam64
        larl %r15, boot_stack_top
        brasl %r14, f___start
halted:
        jg halted
f___start:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        brasl %r14, f_main
        jg halted
f___block:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -24
        larl %r2, b_SCCB
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4095
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, -4096
        lg %r3, 0(%r15)
        aghi %r15, 8
        ngr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4096
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        lghi %r2, 0
        stg %r2, -16(%r11)
        lghi %r2, 32
        stg %r2, -24(%r11)
L1:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L3
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
L2:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L1
L3:
        lg %r2, -8(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f___sclp:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        lghi %r2, 1
        larl %r1, g_SCLP_ON
        stg %r2, 0(%r1)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___block
        aghi %r15, 8
        stg %r2, -8(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 28
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 11
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 15
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 64
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 19
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 64
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lgfi %r2, 7864325
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r6, 0(%r15)
        lg %r1, 8(%r15)
        aghi %r15, 16
        servc %r1, %r6
        lghi %r2, 0
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f___putc:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        larl %r1, g_SCLP_ON
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L4
        brasl %r14, f___sclp
L4:
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___block
        aghi %r15, 8
        stg %r2, -8(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 15
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 9
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 7
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 26
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 14
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lgfi %r2, 7733253
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r6, 0(%r15)
        lg %r1, 8(%r15)
        aghi %r15, 16
        servc %r1, %r6
        lghi %r2, 0
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f___getc:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -16
        larl %r1, g_SCLP_ON
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L6
        brasl %r14, f___sclp
L6:
        larl %r1, g_KEYS
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L8
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___block
        aghi %r15, 8
        stg %r2, -16(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 128
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lgfi %r2, 7798789
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r6, 0(%r15)
        lg %r1, 8(%r15)
        aghi %r15, 16
        servc %r1, %r6
        lghi %r2, 0
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 6
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L12
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 7
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L12
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 26
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L12:
        ltgr %r2, %r2
        jgz L10
        lghi %r2, -1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L10:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 256
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 9
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 6
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        larl %r1, g_KEYS
        stg %r2, 0(%r1)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 14
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        larl %r1, g_KEY_AT
        stg %r2, 0(%r1)
        larl %r1, g_KEYS
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 12, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L13
        lghi %r2, 0
        larl %r1, g_KEYS
        stg %r2, 0(%r1)
        lghi %r2, -1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L13:
L8:
        larl %r1, g_KEY_AT
        lg %r2, 0(%r1)
        llgc %r2, 0(%r2)
        stg %r2, -8(%r11)
        larl %r1, g_KEY_AT
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        larl %r1, g_KEY_AT
        stg %r2, 0(%r1)
        larl %r1, g_KEYS
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        larl %r1, g_KEYS
        stg %r2, 0(%r1)
        lg %r2, -8(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_puts:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
L15:
        lg %r2, 16(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L16
        lg %r2, 16(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, 16(%r11)
        jg L15
L16:
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_nl:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lghi %r2, 13
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lghi %r2, 10
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_say:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        brasl %r14, f_nl
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_putn:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L17
        lghi %r2, 45
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lg %r2, 16(%r11)
        lcgr %r2, %r2
        stg %r2, 16(%r11)
L17:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L19
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        lgr %r5, %r3
        dsgr %r4, %r2
        lgr %r2, %r5
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
L19:
        lghi %r2, 48
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        lgr %r5, %r3
        dsgr %r4, %r2
        lgr %r2, %r4
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_same:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
L21:
        lg %r2, 24(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L23
        lg %r2, 24(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        llgc %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
L23:
        ltgr %r2, %r2
        jgz L22
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, 24(%r11)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, 16(%r11)
        jg L21
L22:
        lg %r2, 24(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        llgc %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_length:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        lghi %r2, 0
        stg %r2, -8(%r11)
L24:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L25
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L24
L25:
        lg %r2, -8(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_pad:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -16
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_length
        aghi %r15, 8
        stg %r2, -8(%r11)
        lg %r2, 16(%r11)
        stg %r2, -16(%r11)
L26:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L28
        lghi %r2, 32
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
L27:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L26
L28:
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_put:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L29
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L29:
        larl %r2, b_CAB
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 48(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        larl %r1, g_COUNT
        stg %r2, 0(%r1)
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_find:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -24
        lghi %r2, 0
        stg %r2, -8(%r11)
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        stg %r2, -24(%r11)
L31:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L33
        larl %r2, b_CAB
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        lg %r2, -16(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L34
        lg %r2, -16(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L34:
L32:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L31
L33:
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_run:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -8(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L36
        lg %r2, 24(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L36:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        basr %r14, %r2
        aghi %r15, 8
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_hello:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        larl %r2, s_2
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_primes:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -32
        larl %r2, s_4
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lghi %r2, 2
        stg %r2, -8(%r11)
        lghi %r2, 100
        stg %r2, -32(%r11)
L38:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L40
        lghi %r2, 2
        stg %r2, -16(%r11)
        lghi %r2, 1
        stg %r2, -24(%r11)
L41:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 12, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L42
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        lgr %r5, %r3
        dsgr %r4, %r2
        lgr %r2, %r4
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L43
        lghi %r2, 0
        stg %r2, -24(%r11)
        jg L42
L43:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L41
L42:
        lg %r2, -24(%r11)
        ltgr %r2, %r2
        jgz L45
        lghi %r2, 32
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
L45:
L39:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L38
L40:
        brasl %r14, f_nl
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_fib:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -40
        larl %r2, s_5
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lghi %r2, 0
        stg %r2, -8(%r11)
        lghi %r2, 1
        stg %r2, -16(%r11)
        lghi %r2, 0
        stg %r2, -24(%r11)
        lghi %r2, 23
        stg %r2, -40(%r11)
L47:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L49
        lghi %r2, 32
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -32(%r11)
        lg %r2, -16(%r11)
        stg %r2, -8(%r11)
        lg %r2, -32(%r11)
        stg %r2, -16(%r11)
L48:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
        jg L47
L49:
        brasl %r14, f_nl
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_total:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -24
        lghi %r2, 0
        stg %r2, -8(%r11)
        lghi %r2, 1
        stg %r2, -16(%r11)
        lghi %r2, 101
        stg %r2, -24(%r11)
L50:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L52
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
L51:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L50
L52:
        larl %r2, s_6
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        brasl %r14, f_nl
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_move:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L53
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L53:
        lg %r2, 40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_move
        aghi %r15, 32
        larl %r1, g_MOVES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        larl %r1, g_MOVES
        stg %r2, 0(%r1)
        lg %r2, 40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_move
        aghi %r15, 32
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_hanoi:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lghi %r2, 0
        larl %r1, g_MOVES
        stg %r2, 0(%r1)
        lghi %r2, 10
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_move
        aghi %r15, 32
        larl %r2, s_7
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r1, g_MOVES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_sort:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -56
        lg %r2, 16(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L55
        larl %r2, s_9
        stg %r2, 16(%r11)
L55:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_length
        aghi %r15, 8
        stg %r2, -8(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 31
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 2, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L57
        lghi %r2, 31
        stg %r2, -8(%r11)
L57:
        lghi %r2, 0
        stg %r2, -16(%r11)
        lg %r2, -8(%r11)
        stg %r2, -40(%r11)
L59:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L61
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
L60:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L59
L61:
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lghi %r2, 0
        stg %r2, -16(%r11)
        lg %r2, -8(%r11)
        stg %r2, -48(%r11)
L62:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -48(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L64
        lghi %r2, 0
        stg %r2, -24(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -56(%r11)
L65:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L67
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 2, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L68
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        stg %r2, -32(%r11)
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
L68:
L66:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
        jg L65
L67:
L63:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L62
L64:
        larl %r2, s_10
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_11
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_bits:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -32
        lghi %r2, 7
        stg %r2, -8(%r11)
        lghi %r2, -6
        stg %r2, -16(%r11)
        lghi %r2, 12
        stg %r2, -24(%r11)
        lghi %r2, 30000
        stg %r2, -32(%r11)
        larl %r2, s_12
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lghi %r2, 64
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_13
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_14
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sllg %r2, %r3, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_15
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 9
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        srag %r2, %r3, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_16
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        lgr %r5, %r3
        dsgr %r4, %r2
        lgr %r2, %r5
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_17
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        lgr %r5, %r3
        dsgr %r4, %r2
        lgr %r2, %r4
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_18
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_19
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -24(%r11)
        lghi %r6, -1
        xgr %r2, %r6
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_echo:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_free_place:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        larl %r2, b_SLOTS
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_USED
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 15
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, -16
        lg %r3, 0(%r15)
        aghi %r15, 8
        ngr %r2, %r3
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_room:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lgfi %r2, 262144
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 256
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L70
        larl %r2, s_20
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L70:
        larl %r2, s_21
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        brasl %r14, f_free_place
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_22
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, b_SLOTS
        aghi %r15, -8
        stg %r2, 0(%r15)
        lgfi %r2, 262144
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_free_place
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_23
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_hexin:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -32
        lghi %r2, 0
        stg %r2, -8(%r11)
        lghi %r2, 0
        stg %r2, -16(%r11)
L72:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L73
        brasl %r14, f___getc
        stg %r2, -24(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L74
        jg L72
L74:
        lghi %r2, -1
        stg %r2, -32(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 48
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L78
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 57
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 12, . + 8
        lghi %r2, 0
L78:
        ltgr %r2, %r2
        jgz L76
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 48
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -32(%r11)
        jg L77
L76:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 97
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L81
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 102
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 12, . + 8
        lghi %r2, 0
L81:
        ltgr %r2, %r2
        jgz L79
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 87
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -32(%r11)
        jg L80
L79:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 65
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L84
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 70
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 12, . + 8
        lghi %r2, 0
L84:
        ltgr %r2, %r2
        jgz L82
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 55
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -32(%r11)
        jg L83
L82:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 46
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L85
        lghi %r2, -1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L85:
L83:
L80:
L77:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L87
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
L87:
        jg L72
L73:
        lg %r2, -8(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_load:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -56
        lgfi %r2, 262144
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 256
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L89
        brasl %r14, f_room
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L89:
        brasl %r14, f_free_place
        stg %r2, -8(%r11)
        lghi %r2, 72
        stg %r2, -16(%r11)
        larl %r2, s_24
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        stg %r2, -24(%r11)
L91:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L92
        brasl %r14, f_hexin
        stg %r2, -56(%r11)
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L93
        larl %r2, s_25
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L93:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
        jg L91
L92:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -32(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -40(%r11)
        lg %r2, -8(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 79
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L95
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 77
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L95
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 83
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L95
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 65
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L95
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
L95:
        stg %r2, -48(%r11)
        lg %r2, -48(%r11)
        ltgr %r2, %r2
        jgz L96
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L96
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L96
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L96
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, b_SLOTS
        aghi %r15, -8
        stg %r2, 0(%r15)
        lgfi %r2, 262144
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 12, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L96
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
L96:
        stg %r2, -48(%r11)
L97:
        brasl %r14, f_hexin
        stg %r2, -56(%r11)
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L99
        jg L98
L99:
        lg %r2, -48(%r11)
        ltgr %r2, %r2
        jgz L103
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
L103:
        ltgr %r2, %r2
        jgz L101
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
L101:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
        jg L97
L98:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L106
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L106:
        ltgr %r2, %r2
        jgz L104
        larl %r2, s_26
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L104:
L107:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L108
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
        jg L107
L108:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 40
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 48
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 56
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, b_SLOTS
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        larl %r1, g_USED
        stg %r2, 0(%r1)
        larl %r2, s_27
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_28
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_29
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_listing:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -24
        lghi %r2, 0
        stg %r2, -8(%r11)
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        stg %r2, -24(%r11)
L109:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L111
        larl %r2, b_CAB
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        larl %r2, s_30
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -16(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_pad
        aghi %r15, 16
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 6
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_pad
        aghi %r15, 16
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
L110:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L109
L111:
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_selftest:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -24
        larl %r2, s_31
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        stg %r2, -8(%r11)
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        stg %r2, -24(%r11)
L112:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L114
        larl %r2, b_CAB
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L117
        lg %r2, -16(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_32
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
L117:
        ltgr %r2, %r2
        jgz L115
        larl %r2, s_30
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -16(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_pad
        aghi %r15, 16
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_33
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_run
        aghi %r15, 16
L115:
L113:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L112
L114:
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_readline:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -16
        lghi %r2, 0
        stg %r2, -8(%r11)
L118:
        brasl %r14, f___getc
        stg %r2, -16(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L120
        jg L118
L120:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 13
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L122
        jg L119
L122:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L126
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 127
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
L126:
        ltgr %r2, %r2
        jgz L124
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 2, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L127
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -8(%r11)
        lghi %r2, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lghi %r2, 32
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lghi %r2, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
L127:
        jg L118
L124:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L131
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 78
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
L131:
        ltgr %r2, %r2
        jgz L129
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
L129:
        jg L118
L119:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        brasl %r14, f_nl
        lg %r2, -8(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_command:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -24
        larl %r2, b_LINE
        stg %r2, -8(%r11)
L132:
        lg %r2, -8(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L134
        lg %r2, -8(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L134:
        ltgr %r2, %r2
        jgz L133
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L132
L133:
        lg %r2, -8(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L135
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
L137:
        lg %r2, -8(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L138
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L137
L138:
L135:
        larl %r2, b_LINE
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L139
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L139:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_34
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L141
        larl %r2, s_35
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_36
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_37
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_38
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_39
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_40
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_41
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_42
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L141:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_43
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L143
        brasl %r14, f_listing
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L143:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_44
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L145
        brasl %r14, f_selftest
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L145:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_45
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L147
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L147:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_46
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L149
        brasl %r14, f_room
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L149:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_47
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L151
        brasl %r14, f_load
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L151:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_48
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgnz L155
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_49
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
L155:
        ltgr %r2, %r2
        jgz L153
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_find
        aghi %r15, 8
        stg %r2, -24(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L156
        larl %r2, s_50
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        jg L157
L156:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_49
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L158
        larl %r2, s_51
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -24(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_52
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_53
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        jg L159
L158:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L160
        larl %r2, s_54
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        jg L161
L160:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
L161:
L159:
L157:
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L153:
        larl %r2, b_LINE
        stg %r2, -16(%r11)
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_55
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L162
        lg %r2, -8(%r11)
        stg %r2, -16(%r11)
L164:
        lg %r2, -8(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L166
        lg %r2, -8(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L166:
        ltgr %r2, %r2
        jgz L165
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L164
L165:
        lg %r2, -8(%r11)
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L167
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
L167:
L162:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_find
        aghi %r15, 8
        stg %r2, -24(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L169
        larl %r2, s_56
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L169:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_run
        aghi %r15, 16
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_main:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        larl %r2, s_57
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_58
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_59
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_60
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_61
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_58
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_62
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_63
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_64
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_65
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_66
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, f_hello
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_67
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_65
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_68
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, f_primes
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_69
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_65
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_70
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, f_fib
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_71
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_65
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_72
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, f_total
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_73
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_65
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_74
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, f_hanoi
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_75
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_65
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_76
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, f_sort
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_77
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_65
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_78
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, f_bits
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_32
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_65
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_79
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, f_echo
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        brasl %r14, f_nl
        larl %r2, s_80
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_81
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_82
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        brasl %r14, f_selftest
L171:
        larl %r2, s_83
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        brasl %r14, f_readline
        brasl %r14, f_command
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L173
        jg L172
L173:
        jg L171
L172:
        larl %r2, s_84
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        jg halted
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
        .balign 8
        .balign 2
s_0:
        .ascii "s390x (IBM Z)"; .byte 0
        .balign 2
s_1:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
        .balign 2
s_2:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
        .balign 2
s_3:
        .ascii "."; .byte 0
        .balign 2
s_4:
        .ascii "Primes below 100:"; .byte 0
        .balign 2
s_5:
        .ascii "Fibonacci:"; .byte 0
        .balign 2
s_6:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
        .balign 2
s_7:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
        .balign 2
s_8:
        .ascii " moves."; .byte 0
        .balign 2
s_9:
        .ascii "functional objects"; .byte 0
        .balign 2
s_10:
        .ascii "Its letters in order: ["; .byte 0
        .balign 2
s_11:
        .ascii "]"; .byte 0
        .balign 2
s_12:
        .ascii "A word of this machine: "; .byte 0
        .balign 2
s_13:
        .ascii " bits. 7 * -6 = "; .byte 0
        .balign 2
s_14:
        .ascii ", 1 << 12 = "; .byte 0
        .balign 2
s_15:
        .ascii ", 30000 >> 3 = "; .byte 0
        .balign 2
s_16:
        .ascii ", 30000 // 7 = "; .byte 0
        .balign 2
s_17:
        .ascii ", 30000 % 7 = "; .byte 0
        .balign 2
s_18:
        .ascii ", 12 ^ 7 = "; .byte 0
        .balign 2
s_19:
        .ascii ", ~12 = "; .byte 0
        .balign 2
s_20:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
        .balign 2
s_21:
        .ascii "An object that comes now is to lie at "; .byte 0
        .balign 2
s_22:
        .ascii "; "; .byte 0
        .balign 2
s_23:
        .ascii " bytes are free."; .byte 0
        .balign 2
s_24:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
        .balign 2
s_25:
        .ascii "That was too short to be an object."; .byte 0
        .balign 2
s_26:
        .ascii "Not taken: not an object made for this machine and this place (ask `room`), or the cabinet is full."; .byte 0
        .balign 2
s_27:
        .ascii "Taken into the cabinet: "; .byte 0
        .balign 2
s_28:
        .ascii ", "; .byte 0
        .balign 2
s_29:
        .ascii " bytes."; .byte 0
        .balign 2
s_30:
        .ascii "  "; .byte 0
        .balign 2
s_31:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
        .balign 2
s_32:
        .ascii "echo"; .byte 0
        .balign 2
s_33:
        .byte 0
        .balign 2
s_34:
        .ascii "help"; .byte 0
        .balign 2
s_35:
        .ascii "list            the objects of the cabinet"; .byte 0
        .balign 2
s_36:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
        .balign 2
s_37:
        .ascii "meta NAME       its META"; .byte 0
        .balign 2
s_38:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
        .balign 2
s_39:
        .ascii "selftest        every program called"; .byte 0
        .balign 2
s_40:
        .ascii "room            where an object that comes later is to lie"; .byte 0
        .balign 2
s_41:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
        .balign 2
s_42:
        .ascii "off             the machine stops"; .byte 0
        .balign 2
s_43:
        .ascii "list"; .byte 0
        .balign 2
s_44:
        .ascii "selftest"; .byte 0
        .balign 2
s_45:
        .ascii "off"; .byte 0
        .balign 2
s_46:
        .ascii "room"; .byte 0
        .balign 2
s_47:
        .ascii "load"; .byte 0
        .balign 2
s_48:
        .ascii "show"; .byte 0
        .balign 2
s_49:
        .ascii "meta"; .byte 0
        .balign 2
s_50:
        .ascii "No such object in the cabinet."; .byte 0
        .balign 2
s_51:
        .ascii "name:"; .byte 0
        .balign 2
s_52:
        .ascii "  type:"; .byte 0
        .balign 2
s_53:
        .ascii "  what:"; .byte 0
        .balign 2
s_54:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
        .balign 2
s_55:
        .ascii "run"; .byte 0
        .balign 2
s_56:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
        .balign 2
s_57:
        .ascii "readme"; .byte 0
        .balign 2
s_58:
        .ascii "text"; .byte 0
        .balign 2
s_59:
        .ascii "what this is"; .byte 0
        .balign 2
s_60:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
        .balign 2
s_61:
        .ascii "rules"; .byte 0
        .balign 2
s_62:
        .ascii "the rules of the system"; .byte 0
        .balign 2
s_63:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
        .balign 2
s_64:
        .ascii "hello"; .byte 0
        .balign 2
s_65:
        .ascii "app"; .byte 0
        .balign 2
s_66:
        .ascii "a greeting"; .byte 0
        .balign 2
s_67:
        .ascii "primes"; .byte 0
        .balign 2
s_68:
        .ascii "the primes below 100"; .byte 0
        .balign 2
s_69:
        .ascii "fib"; .byte 0
        .balign 2
s_70:
        .ascii "23 numbers of Fibonacci"; .byte 0
        .balign 2
s_71:
        .ascii "total"; .byte 0
        .balign 2
s_72:
        .ascii "1 + 2 + ... + 100"; .byte 0
        .balign 2
s_73:
        .ascii "hanoi"; .byte 0
        .balign 2
s_74:
        .ascii "ten discs moved, the moves counted"; .byte 0
        .balign 2
s_75:
        .ascii "sort"; .byte 0
        .balign 2
s_76:
        .ascii "the letters of a text put in order"; .byte 0
        .balign 2
s_77:
        .ascii "bits"; .byte 0
        .balign 2
s_78:
        .ascii "the word of this machine and its arithmetic"; .byte 0
        .balign 2
s_79:
        .ascii "what was typed, said back"; .byte 0
        .balign 2
s_80:
        .ascii "NinuxOS seed 0.2 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
        .balign 2
s_81:
        .ascii "Cabinet: "; .byte 0
        .balign 2
s_82:
        .ascii " objects. Type 'help'."; .byte 0
        .balign 2
s_83:
        .ascii "ninux> "; .byte 0
        .balign 2
s_84:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_SCCB: .skip 12288
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
g_SCLP_ON: .skip 8
g_KEYS: .skip 8
g_KEY_AT: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_USED: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
