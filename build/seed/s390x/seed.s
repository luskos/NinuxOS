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
L70:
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
        jgz L72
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
        larl %r2, s_20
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
L71:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L70
L72:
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
        larl %r2, s_21
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        stg %r2, -8(%r11)
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        stg %r2, -24(%r11)
L73:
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
        jgz L75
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
        jgz L78
        lg %r2, -16(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_22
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
L78:
        ltgr %r2, %r2
        jgz L76
        larl %r2, s_20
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
        larl %r2, s_23
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_run
        aghi %r15, 16
L76:
L74:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L73
L75:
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
L79:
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
        jgz L81
        jg L79
L81:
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
        jgz L83
        jg L80
L83:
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
        jgnz L87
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
L87:
        ltgr %r2, %r2
        jgz L85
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
        jgz L88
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
L88:
        jg L79
L85:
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
        jgz L92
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
L92:
        ltgr %r2, %r2
        jgz L90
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
L90:
        jg L79
L80:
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
L93:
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
        jgz L95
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
L95:
        ltgr %r2, %r2
        jgz L94
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L93
L94:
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
        jgz L96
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
L98:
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
        jgz L99
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L98
L99:
L96:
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
        jgz L100
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L100:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_24
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L102
        larl %r2, s_25
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_26
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_27
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_28
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_29
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_30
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
L102:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_31
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L104
        brasl %r14, f_listing
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L104:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_32
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L106
        brasl %r14, f_selftest
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L106:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_33
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L108
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L108:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_34
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgnz L112
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_35
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
L112:
        ltgr %r2, %r2
        jgz L110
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
        jgz L113
        larl %r2, s_36
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        jg L114
L113:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_35
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L115
        larl %r2, s_37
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
        larl %r2, s_38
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
        larl %r2, s_39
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
        jg L116
L115:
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
        jgz L117
        larl %r2, s_40
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        jg L118
L117:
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
L118:
L116:
L114:
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L110:
        larl %r2, b_LINE
        stg %r2, -16(%r11)
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_41
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L119
        lg %r2, -8(%r11)
        stg %r2, -16(%r11)
L121:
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
        jgz L123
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
L123:
        ltgr %r2, %r2
        jgz L122
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L121
L122:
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
        jgz L124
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
L124:
L119:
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
        jgz L126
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
L126:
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
        larl %r2, s_43
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_44
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_45
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_46
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_47
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_44
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_48
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_49
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_50
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_51
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_52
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
        larl %r2, s_53
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_51
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_54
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
        larl %r2, s_55
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_51
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_56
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
        larl %r2, s_57
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_51
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_58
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
        larl %r2, s_59
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_51
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_60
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
        larl %r2, s_61
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_51
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_62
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
        larl %r2, s_63
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_51
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_64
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
        larl %r2, s_22
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_51
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_65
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
        larl %r2, s_66
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_67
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
        larl %r2, s_68
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        brasl %r14, f_selftest
L128:
        larl %r2, s_69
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
        jgz L130
        jg L129
L130:
        jg L128
L129:
        larl %r2, s_70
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
        .ascii "  "; .byte 0
        .balign 2
s_21:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
        .balign 2
s_22:
        .ascii "echo"; .byte 0
        .balign 2
s_23:
        .byte 0
        .balign 2
s_24:
        .ascii "help"; .byte 0
        .balign 2
s_25:
        .ascii "list            the objects of the cabinet"; .byte 0
        .balign 2
s_26:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
        .balign 2
s_27:
        .ascii "meta NAME       its META"; .byte 0
        .balign 2
s_28:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
        .balign 2
s_29:
        .ascii "selftest        every program called"; .byte 0
        .balign 2
s_30:
        .ascii "off             the machine stops"; .byte 0
        .balign 2
s_31:
        .ascii "list"; .byte 0
        .balign 2
s_32:
        .ascii "selftest"; .byte 0
        .balign 2
s_33:
        .ascii "off"; .byte 0
        .balign 2
s_34:
        .ascii "show"; .byte 0
        .balign 2
s_35:
        .ascii "meta"; .byte 0
        .balign 2
s_36:
        .ascii "No such object in the cabinet."; .byte 0
        .balign 2
s_37:
        .ascii "name:"; .byte 0
        .balign 2
s_38:
        .ascii "  type:"; .byte 0
        .balign 2
s_39:
        .ascii "  what:"; .byte 0
        .balign 2
s_40:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
        .balign 2
s_41:
        .ascii "run"; .byte 0
        .balign 2
s_42:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
        .balign 2
s_43:
        .ascii "readme"; .byte 0
        .balign 2
s_44:
        .ascii "text"; .byte 0
        .balign 2
s_45:
        .ascii "what this is"; .byte 0
        .balign 2
s_46:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
        .balign 2
s_47:
        .ascii "rules"; .byte 0
        .balign 2
s_48:
        .ascii "the rules of the system"; .byte 0
        .balign 2
s_49:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
        .balign 2
s_50:
        .ascii "hello"; .byte 0
        .balign 2
s_51:
        .ascii "app"; .byte 0
        .balign 2
s_52:
        .ascii "a greeting"; .byte 0
        .balign 2
s_53:
        .ascii "primes"; .byte 0
        .balign 2
s_54:
        .ascii "the primes below 100"; .byte 0
        .balign 2
s_55:
        .ascii "fib"; .byte 0
        .balign 2
s_56:
        .ascii "23 numbers of Fibonacci"; .byte 0
        .balign 2
s_57:
        .ascii "total"; .byte 0
        .balign 2
s_58:
        .ascii "1 + 2 + ... + 100"; .byte 0
        .balign 2
s_59:
        .ascii "hanoi"; .byte 0
        .balign 2
s_60:
        .ascii "ten discs moved, the moves counted"; .byte 0
        .balign 2
s_61:
        .ascii "sort"; .byte 0
        .balign 2
s_62:
        .ascii "the letters of a text put in order"; .byte 0
        .balign 2
s_63:
        .ascii "bits"; .byte 0
        .balign 2
s_64:
        .ascii "the word of this machine and its arithmetic"; .byte 0
        .balign 2
s_65:
        .ascii "what was typed, said back"; .byte 0
        .balign 2
s_66:
        .ascii "NinuxOS seed 0.1 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
        .balign 2
s_67:
        .ascii "Cabinet: "; .byte 0
        .balign 2
s_68:
        .ascii " objects. Type 'help'."; .byte 0
        .balign 2
s_69:
        .ascii "ninux> "; .byte 0
        .balign 2
s_70:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_SCCB: .skip 12288
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
g_SCLP_ON: .skip 8
g_KEYS: .skip 8
g_KEY_AT: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
