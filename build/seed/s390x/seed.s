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
        lghi %r2, 2
        larl %r1, g_OWNER
        stg %r2, 0(%r1)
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
f_tm_puts:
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
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_tm_putn:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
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
        jgz L17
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
        brasl %r14, f_tm_putn
        aghi %r15, 8
L17:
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
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_tm_nl:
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
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
f_tm_head:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lghi %r2, 48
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
f_tm_seal:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 23374
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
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
f_tm_write:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 23374
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, 48(%r11)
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
        lg %r2, 48(%r11)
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
        lg %r2, 48(%r11)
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
        lg %r2, 48(%r11)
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
        lg %r2, 48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 40
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_seal
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, 48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, 48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 23886
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, 48(%r11)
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
f_tm_fill:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -16
        lghi %r2, 0
        stg %r2, -8(%r11)
        lg %r2, 24(%r11)
        stg %r2, -16(%r11)
L19:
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
        jgz L21
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
L20:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L19
L21:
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
f_tm_start:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 24(%r11)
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
        larl %r1, g_TM_FROM
        stg %r2, 0(%r1)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, -16
        lg %r3, 0(%r15)
        aghi %r15, 8
        ngr %r2, %r3
        larl %r1, g_TM_BYTES
        stg %r2, 0(%r1)
        lghi %r2, 0
        larl %r1, g_TM_FAULTS
        stg %r2, 0(%r1)
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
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
        jgz L22
        lghi %r2, 0
        larl %r1, g_TM_BYTES
        stg %r2, 0(%r1)
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L22:
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 229
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_fill
        aghi %r15, 24
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_write
        aghi %r15, 40
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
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
f_tm_inside:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_head
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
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
f_tm_holds:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_head
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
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
f_tm_sound:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -8(%r11)
        lg %r2, 16(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 23374
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L26
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 40
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_seal
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L26:
        ltgr %r2, %r2
        jgz L24
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L24:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_head
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L29
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 2, . + 8
        lghi %r2, 0
L29:
        ltgr %r2, %r2
        jgz L27
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L27:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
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
        jgz L30
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 23886
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
L30:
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
f_tm_next:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_sound
        aghi %r15, 8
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
        jgz L33
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 40
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_seal
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L33:
        ltgr %r2, %r2
        jgz L31
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L31:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, 16(%r11)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L34
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L34:
        lg %r2, 16(%r11)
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
f_tm_find:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        larl %r1, g_TM_BYTES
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
        jgz L36
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L36:
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        stg %r2, -8(%r11)
L38:
        lg %r2, -8(%r11)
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
        jgz L39
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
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
        jgz L42
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
L42:
        ltgr %r2, %r2
        jgz L40
        lg %r2, -8(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L40:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_next
        aghi %r15, 8
        stg %r2, -8(%r11)
        jg L38
L39:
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
f_tm_free:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -16
        lghi %r2, 0
        stg %r2, -8(%r11)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        stg %r2, -16(%r11)
L43:
        lg %r2, -16(%r11)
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
        jgz L45
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L45:
        ltgr %r2, %r2
        jgz L44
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
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L46
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_holds
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
L46:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_next
        aghi %r15, 8
        stg %r2, -16(%r11)
        jg L43
L44:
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
f_tm_largest:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -16
        lghi %r2, 0
        stg %r2, -8(%r11)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        stg %r2, -16(%r11)
L48:
        lg %r2, -16(%r11)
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
        jgz L50
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L50:
        ltgr %r2, %r2
        jgz L49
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
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L53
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
        jgnz L54
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_holds
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_holds
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 2, . + 8
        lghi %r2, 0
L54:
L53:
        ltgr %r2, %r2
        jgz L51
        lg %r2, -16(%r11)
        stg %r2, -8(%r11)
L51:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_next
        aghi %r15, 8
        stg %r2, -16(%r11)
        jg L48
L49:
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
f_tm_may:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        brasl %r14, f_tm_free
        stg %r2, -8(%r11)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L55
        lg %r2, -8(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L55:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4096
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -8(%r11)
        lg %r2, -8(%r11)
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
        jgz L57
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L57:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        lg %r3, 0(%r15)
        aghi %r15, 8
        lgr %r5, %r3
        dsgr %r4, %r2
        lgr %r2, %r5
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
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
f_tm_give:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -64
        larl %r1, g_TM_BYTES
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
        jgnz L61
        lg %r2, 40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L61
        lg %r2, 48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L61
        lg %r2, 40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_may
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 2, . + 8
        lghi %r2, 0
L61:
        ltgr %r2, %r2
        jgz L59
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L59:
        brasl %r14, f_tm_head
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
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
        stg %r2, -8(%r11)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        stg %r2, -16(%r11)
L62:
        lg %r2, -16(%r11)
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
        jgz L63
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
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L66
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
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L66
        lg %r2, 16(%r11)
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
        jgnz L67
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
L67:
L66:
        ltgr %r2, %r2
        jgz L64
        jg L63
L64:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_next
        aghi %r15, 8
        stg %r2, -16(%r11)
        jg L62
L63:
        lg %r2, -16(%r11)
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
        jgz L68
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L68:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -24(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_head
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L70
        lg %r2, -24(%r11)
        stg %r2, -8(%r11)
L70:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        stg %r2, -32(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_head
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -40(%r11)
        lghi %r2, 0
        stg %r2, -48(%r11)
        lghi %r2, 0
        stg %r2, -56(%r11)
        lg %r2, -40(%r11)
        stg %r2, -64(%r11)
L72:
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -64(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L74
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 229
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L75
        lghi %r2, 1
        stg %r2, -48(%r11)
L75:
L73:
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -56(%r11)
        jg L72
L74:
        lg %r2, -48(%r11)
        ltgr %r2, %r2
        jgz L77
        larl %r1, g_TM_FAULTS
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        larl %r1, g_TM_FAULTS
        stg %r2, 0(%r1)
        larl %r2, s_1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        brasl %r14, f_tm_nl
L77:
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
        jgz L79
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_write
        aghi %r15, 40
L79:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_write
        aghi %r15, 40
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_head
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_fill
        aghi %r15, 24
        lg %r2, -32(%r11)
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
f_tm_take:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -40
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_find
        aghi %r15, 8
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
        jgnz L83
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L83
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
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
L83:
        ltgr %r2, %r2
        jgz L81
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L81:
        lg %r2, -8(%r11)
        stg %r2, -16(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -24(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -32(%r11)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L86
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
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
        jgz L86
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_sound
        aghi %r15, 8
L86:
        ltgr %r2, %r2
        jgz L84
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
L84:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L89
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 23886
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
L89:
        ltgr %r2, %r2
        jgz L87
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -40(%r11)
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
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
        jgz L92
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_sound
        aghi %r15, 8
        ltgr %r2, %r2
        jgz L92
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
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
L92:
        ltgr %r2, %r2
        jgz L90
        lg %r2, -40(%r11)
        stg %r2, -16(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
L90:
L87:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 229
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_fill
        aghi %r15, 24
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_write
        aghi %r15, 40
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
f_tm_hand:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_find
        aghi %r15, 8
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
        jgnz L95
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L95
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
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
        jgnz L95
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
L95:
        ltgr %r2, %r2
        jgz L93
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
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 40
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_seal
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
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
f_tm_lock:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_find
        aghi %r15, 8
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
        jgnz L98
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L98
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L98:
        ltgr %r2, %r2
        jgz L96
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L96:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 40
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_seal
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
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
f_tm_whose:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_find
        aghi %r15, 8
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
        jgz L99
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L99:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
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
f_tm_off:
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
L101:
        lg %r2, -16(%r11)
        ltgr %r2, %r2
        jgz L103
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L103:
        ltgr %r2, %r2
        jgz L102
        lghi %r2, 0
        stg %r2, -16(%r11)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        stg %r2, -24(%r11)
L104:
        lg %r2, -24(%r11)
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
        jgz L105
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
        lg %r2, 24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L108
        lg %r2, 16(%r11)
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
        jgnz L109
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
L109:
L108:
        ltgr %r2, %r2
        jgz L106
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_take
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        lghi %r2, 1
        stg %r2, -16(%r11)
        jg L105
L106:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_next
        aghi %r15, 8
        stg %r2, -24(%r11)
        jg L104
L105:
        jg L101
L102:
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
f_tm_leave:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 16(%r11)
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
        jgz L110
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L110:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_off
        aghi %r15, 16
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
f_tm_end_call:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 16(%r11)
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
        jgz L112
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L112:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_off
        aghi %r15, 16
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
f_tm_list:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -16
        larl %r1, g_TM_BYTES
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
        jgz L114
        larl %r2, s_2
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        brasl %r14, f_tm_nl
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L114:
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        stg %r2, -8(%r11)
L116:
        lg %r2, -8(%r11)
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
        larl %r2, s_3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_putn
        aghi %r15, 8
        larl %r2, s_4
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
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
        brasl %r14, f_tm_putn
        aghi %r15, 8
        larl %r2, s_5
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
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
        jgz L118
        larl %r2, s_6
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        jg L119
L118:
        larl %r2, s_7
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_putn
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -16(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L120
        larl %r2, s_8
        jg L121
L120:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L122
        larl %r2, s_9
        jg L123
L122:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L124
        larl %r2, s_10
        jg L125
L124:
        larl %r2, s_11
L125:
L123:
L121:
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -16(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L126
        larl %r2, s_12
        jg L127
L126:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L128
        larl %r2, s_13
        jg L129
L128:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L130
        larl %r2, s_14
        jg L131
L130:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L132
        larl %r2, s_15
        jg L133
L132:
        larl %r2, s_16
L133:
L131:
L129:
L127:
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
L119:
        brasl %r14, f_tm_nl
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_next
        aghi %r15, 8
        stg %r2, -8(%r11)
        jg L116
L117:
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
f_tm_check:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -64
        lghi %r2, 0
        stg %r2, -8(%r11)
        lghi %r2, 0
        stg %r2, -16(%r11)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        stg %r2, -24(%r11)
L134:
        lg %r2, -24(%r11)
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
        jgz L136
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L136:
        ltgr %r2, %r2
        jgz L135
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -32(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_sound
        aghi %r15, 8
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
        jgz L137
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        larl %r2, s_17
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_putn
        aghi %r15, 8
        lg %r2, -24(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 23374
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L141
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 40
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_seal
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L141:
        ltgr %r2, %r2
        jgz L139
        larl %r2, s_18
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        brasl %r14, f_tm_nl
        lg %r2, -8(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L139:
        larl %r2, s_19
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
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
        brasl %r14, f_tm_putn
        aghi %r15, 8
        larl %r2, s_20
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        brasl %r14, f_tm_nl
        jg L138
L137:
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
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L142
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        stg %r2, -40(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_holds
        aghi %r15, 8
        stg %r2, -48(%r11)
        lghi %r2, 0
        stg %r2, -56(%r11)
        lg %r2, -48(%r11)
        stg %r2, -64(%r11)
L144:
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -64(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L146
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 229
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L147
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        larl %r2, s_21
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_FROM
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_putn
        aghi %r15, 8
        larl %r2, s_22
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        brasl %r14, f_tm_nl
        jg L146
L147:
L145:
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -56(%r11)
        jg L144
L146:
L142:
L138:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_next
        aghi %r15, 8
        stg %r2, -24(%r11)
        jg L134
L135:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L149
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        larl %r2, s_23
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        brasl %r14, f_tm_nl
L149:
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
f_vt_at:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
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
f_vt_new:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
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
        jgz L151
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L151:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 31574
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
        lg %r2, 16(%r11)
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
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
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
f_vt_set:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -8
        lg %r2, 48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_at
        aghi %r15, 16
        stg %r2, -8(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 32(%r11)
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
        lg %r2, 24(%r11)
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
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, 40(%r11)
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
f_vt_put:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_at
        aghi %r15, 16
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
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
f_vt_get:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_at
        aghi %r15, 16
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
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
f_vt_row:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -16
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_get
        aghi %r15, 16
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
        jgnz L155
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_whose
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L155:
        ltgr %r2, %r2
        jgz L153
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L153:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_find
        aghi %r15, 8
        stg %r2, -16(%r11)
        lg %r2, -16(%r11)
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
        jgnz L158
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L158:
        ltgr %r2, %r2
        jgz L156
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L156:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_holds
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        lgr %r5, %r3
        dsgr %r4, %r2
        lgr %r2, %r5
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
f_vt_check:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -80
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_whose
        aghi %r15, 8
        stg %r2, -8(%r11)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_find
        aghi %r15, 8
        stg %r2, -16(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L161
        lg %r2, -16(%r11)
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
        jgnz L161
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L161
        lg %r2, 16(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 31574
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L161:
        ltgr %r2, %r2
        jgz L159
        lghi %r2, -1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L159:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -24(%r11)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L164
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_holds
        aghi %r15, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 2, . + 8
        lghi %r2, 0
L164:
        ltgr %r2, %r2
        jgz L162
        lghi %r2, -1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L162:
        lghi %r2, 0
        stg %r2, -32(%r11)
        lg %r2, -24(%r11)
        stg %r2, -80(%r11)
L165:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -80(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L167
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_at
        aghi %r15, 16
        stg %r2, -40(%r11)
        lg %r2, -40(%r11)
        lg %r2, 0(%r2)
        stg %r2, -48(%r11)
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -56(%r11)
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -64(%r11)
        lg %r2, -48(%r11)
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
        jgnz L170
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 15
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
L170:
        ltgr %r2, %r2
        jgz L168
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L168:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L171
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
        jgnz L175
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgnz L175
        lg %r2, -64(%r11)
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
        jgnz L175
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
L175:
        ltgr %r2, %r2
        jgz L173
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L173:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L178
        lg %r2, -56(%r11)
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
        jgnz L179
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
L179:
L178:
        ltgr %r2, %r2
        jgz L176
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L176:
L171:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 11
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L180
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_row
        aghi %r15, 24
        stg %r2, -72(%r11)
        lg %r2, -72(%r11)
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
        jgnz L184
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_row
        aghi %r15, 24
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -72(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
L184:
        ltgr %r2, %r2
        jgz L182
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L182:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 14
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L187
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_row
        aghi %r15, 24
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -72(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
L187:
        ltgr %r2, %r2
        jgz L185
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L185:
L180:
L166:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -32(%r11)
        jg L165
L167:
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
f_vt_work:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -80
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_at
        aghi %r15, 16
        stg %r2, -8(%r11)
        lg %r2, -8(%r11)
        lg %r2, 0(%r2)
        stg %r2, -16(%r11)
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
        jgz L188
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L188:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L190
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L190:
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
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
        brasl %r14, f_vt_get
        aghi %r15, 16
        stg %r2, -24(%r11)
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_get
        aghi %r15, 16
        stg %r2, -32(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 11
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L192
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -48(%r11)
        lghi %r2, 0
        stg %r2, -56(%r11)
        lg %r2, 32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_row
        aghi %r15, 24
        stg %r2, -80(%r11)
L194:
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -80(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L196
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -64(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 14
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L197
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, -1
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
        stg %r2, -64(%r11)
        jg L198
L197:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -72(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 11
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L199
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -72(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        ngr %r2, %r3
        stg %r2, -64(%r11)
        jg L200
L199:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 12
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L201
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -72(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        ogr %r2, %r3
        stg %r2, -64(%r11)
        jg L202
L201:
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -72(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
        stg %r2, -64(%r11)
L202:
L200:
L198:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -64(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
L195:
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -56(%r11)
        jg L194
L196:
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L192:
        lghi %r2, 0
        stg %r2, -40(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L203
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        ngr %r2, %r3
        stg %r2, -40(%r11)
        jg L204
L203:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L205
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        ogr %r2, %r3
        stg %r2, -40(%r11)
        jg L206
L205:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L207
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
        stg %r2, -40(%r11)
        jg L208
L207:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L209
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, -1
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
        stg %r2, -40(%r11)
        jg L210
L209:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 6
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L211
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -40(%r11)
        jg L212
L211:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 7
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L213
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -40(%r11)
        jg L214
L213:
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
        jgz L215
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
        ltgr %r2, %r2
        jgz L217
        lghi %r2, 1
        stg %r2, -40(%r11)
L217:
        jg L216
L215:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -40(%r11)
        lg %r2, -24(%r11)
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
        jgz L219
        lg %r2, -32(%r11)
        stg %r2, -40(%r11)
L219:
L216:
L214:
L212:
L210:
L208:
L206:
L204:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -40(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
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
f_vt_run:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -72
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_check
        aghi %r15, 8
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
        jgz L221
        larl %r1, g_VT_REFUSED
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        larl %r1, g_VT_REFUSED
        stg %r2, 0(%r1)
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L221:
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_whose
        aghi %r15, 8
        stg %r2, -8(%r11)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -16(%r11)
        lghi %r2, 0
        stg %r2, -24(%r11)
        lg %r2, 16(%r11)
        stg %r2, -48(%r11)
L223:
        lg %r2, -24(%r11)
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
        jgz L225
        lghi %r2, 0
        stg %r2, -32(%r11)
        lg %r2, -16(%r11)
        stg %r2, -56(%r11)
L226:
        lg %r2, -32(%r11)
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
        jgz L228
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_work
        aghi %r15, 24
L227:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -32(%r11)
        jg L226
L228:
        lghi %r2, 0
        stg %r2, -32(%r11)
        lg %r2, -16(%r11)
        stg %r2, -64(%r11)
L229:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -64(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L231
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_at
        aghi %r15, 16
        stg %r2, -40(%r11)
        lg %r2, -40(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L232
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_get
        aghi %r15, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
L232:
L230:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -32(%r11)
        jg L229
L231:
        lghi %r2, 0
        stg %r2, -32(%r11)
        lg %r2, -16(%r11)
        stg %r2, -72(%r11)
L234:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -72(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L236
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_at
        aghi %r15, 16
        stg %r2, -40(%r11)
        lg %r2, -40(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L237
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 24
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
L237:
L235:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -32(%r11)
        jg L234
L236:
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, 24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 16
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
L224:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
        jg L223
L225:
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
f_vt_name:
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
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L239
        larl %r2, s_24
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L239:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L241
        larl %r2, s_25
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L241:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L243
        larl %r2, s_26
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L243:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L245
        larl %r2, s_27
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L245:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L247
        larl %r2, s_28
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L247:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L249
        larl %r2, s_29
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L249:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 6
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L251
        larl %r2, s_30
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L251:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 7
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L253
        larl %r2, s_31
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L253:
        lg %r2, 16(%r11)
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
        jgz L255
        larl %r2, s_32
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L255:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 9
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L257
        larl %r2, s_33
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L257:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L259
        larl %r2, s_34
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L259:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 11
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L261
        larl %r2, s_35
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L261:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 12
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L263
        larl %r2, s_36
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L263:
        lg %r2, 16(%r11)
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
        jgz L265
        larl %r2, s_37
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L265:
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 14
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L267
        larl %r2, s_38
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L267:
        larl %r2, s_39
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
f_vt_list:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -40
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        stg %r2, -8(%r11)
        lghi %r2, 0
        stg %r2, -16(%r11)
        lg %r2, -8(%r11)
        stg %r2, -40(%r11)
L269:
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
        jgz L271
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_at
        aghi %r15, 16
        stg %r2, -24(%r11)
        lg %r2, -24(%r11)
        lg %r2, 0(%r2)
        stg %r2, -32(%r11)
        larl %r2, s_40
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_putn
        aghi %r15, 8
        larl %r2, s_4
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_name
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L272
        larl %r2, s_41
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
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
        brasl %r14, f_tm_putn
        aghi %r15, 8
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L276
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L276
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 14
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L276:
        ltgr %r2, %r2
        jgz L274
        larl %r2, s_42
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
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
        brasl %r14, f_tm_putn
        aghi %r15, 8
L274:
L272:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 11
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L277
        larl %r2, s_43
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_puts
        aghi %r15, 8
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
        brasl %r14, f_tm_putn
        aghi %r15, 8
L277:
        brasl %r14, f_tm_nl
L270:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L269
L271:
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
f_puts:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
L279:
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
        jgz L280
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
        jg L279
L280:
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
        jgz L281
        lghi %r2, 45
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
        lg %r2, 16(%r11)
        lcgr %r2, %r2
        stg %r2, 16(%r11)
L281:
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
        jgz L283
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
L283:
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
L285:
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
        jgz L287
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
L287:
        ltgr %r2, %r2
        jgz L286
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
        jg L285
L286:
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
L288:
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
        jgz L289
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L288
L289:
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
L290:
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
        jgz L292
        lghi %r2, 32
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f___putc
        aghi %r15, 8
L291:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L290
L292:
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
        jgz L293
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L293:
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
L295:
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
        jgz L297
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
        jgz L298
        lg %r2, -16(%r11)
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L298:
L296:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L295
L297:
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
        jgz L300
        lg %r2, 24(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_44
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
L300:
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
        larl %r2, s_45
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_22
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
        larl %r2, s_46
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lghi %r2, 2
        stg %r2, -8(%r11)
        lghi %r2, 100
        stg %r2, -32(%r11)
L302:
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
        jgz L304
        lghi %r2, 2
        stg %r2, -16(%r11)
        lghi %r2, 1
        stg %r2, -24(%r11)
L305:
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
        jgz L306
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
        jgz L307
        lghi %r2, 0
        stg %r2, -24(%r11)
        jg L306
L307:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L305
L306:
        lg %r2, -24(%r11)
        ltgr %r2, %r2
        jgz L309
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
L309:
L303:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L302
L304:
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
        larl %r2, s_47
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
L311:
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
        jgz L313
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
L312:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
        jg L311
L313:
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
L314:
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
        jgz L316
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
L315:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L314
L316:
        larl %r2, s_48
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
        jgz L317
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L317:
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
        larl %r2, s_49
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
        larl %r2, s_50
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
        jgz L319
        larl %r2, s_51
        stg %r2, 16(%r11)
L319:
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
        jgz L321
        lghi %r2, 31
        stg %r2, -8(%r11)
L321:
        lghi %r2, 0
        stg %r2, -16(%r11)
        lg %r2, -8(%r11)
        stg %r2, -40(%r11)
L323:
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
        jgz L325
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
L324:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L323
L325:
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
L326:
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
        jgz L328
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
L329:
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
        jgz L331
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
        jgz L332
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
L332:
L330:
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -24(%r11)
        jg L329
L331:
L327:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L326
L328:
        larl %r2, s_52
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, b_WORK
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_53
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
        larl %r2, s_54
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lghi %r2, 64
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_55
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
        larl %r2, s_56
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
        larl %r2, s_57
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
        larl %r2, s_58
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
        larl %r2, s_59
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
        larl %r2, s_60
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
        larl %r2, s_61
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
        larl %r2, s_22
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
f_room:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -16
        larl %r1, g_TM_BYTES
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
        jgz L334
        larl %r2, s_62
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
L334:
        brasl %r14, f_tm_largest
        stg %r2, -8(%r11)
        lghi %r2, 0
        stg %r2, -16(%r11)
        lg %r2, -8(%r11)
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
        jgz L336
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_holds
        aghi %r15, 8
        stg %r2, -16(%r11)
        larl %r1, g_OWNER
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_may
        aghi %r15, 8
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
        jgz L338
        larl %r1, g_OWNER
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_may
        aghi %r15, 8
        stg %r2, -16(%r11)
L338:
L336:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 64
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L340
        larl %r2, s_63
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
L340:
        larl %r2, s_64
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_65
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_66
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
L342:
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
        jgz L343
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
        jgz L344
        jg L342
L344:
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
        jgz L348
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
L348:
        ltgr %r2, %r2
        jgz L346
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 48
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -32(%r11)
        jg L347
L346:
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
        jgz L351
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
L351:
        ltgr %r2, %r2
        jgz L349
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 87
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -32(%r11)
        jg L350
L349:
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
        jgz L354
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
L354:
        ltgr %r2, %r2
        jgz L352
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 55
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -32(%r11)
        jg L353
L352:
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
        jgz L355
        lghi %r2, -1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L355:
L353:
L350:
L347:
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
        jgz L357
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
L357:
        jg L342
L343:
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
        aghi %r15, -72
        larl %r1, g_TM_BYTES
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
        jgz L359
        brasl %r14, f_room
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L359:
        lghi %r2, 72
        stg %r2, -8(%r11)
        larl %r2, s_67
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        stg %r2, -16(%r11)
L361:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L362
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
        jgz L363
        larl %r2, s_68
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
L363:
        larl %r2, b_HEADBUF
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L361
L362:
        larl %r2, b_HEADBUF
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
        stg %r2, -24(%r11)
        larl %r2, b_HEADBUF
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
        stg %r2, -32(%r11)
        larl %r2, b_HEADBUF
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
        jgz L365
        larl %r2, b_HEADBUF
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
        jgz L365
        larl %r2, b_HEADBUF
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
        jgz L365
        larl %r2, b_HEADBUF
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
L365:
        stg %r2, -40(%r11)
        lg %r2, -40(%r11)
        ltgr %r2, %r2
        jgz L366
        larl %r2, b_HEADBUF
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
        ltgr %r2, %r2
        jgz L366
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L366
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 10, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L366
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
L366:
        stg %r2, -40(%r11)
        lghi %r2, 0
        stg %r2, -48(%r11)
        lg %r2, -40(%r11)
        ltgr %r2, %r2
        jgz L367
        larl %r1, g_OWNER
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, b_HEADBUF
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
        stg %r2, -48(%r11)
L367:
        lg %r2, -48(%r11)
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
        jgz L369
        lghi %r2, 0
        stg %r2, -64(%r11)
        lg %r2, -8(%r11)
        stg %r2, -72(%r11)
L371:
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -72(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L373
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -64(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, b_HEADBUF
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -64(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        llgc %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
L372:
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -64(%r11)
        jg L371
L373:
L369:
L374:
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
        jgz L376
        jg L375
L376:
        lg %r2, -48(%r11)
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
        jgz L380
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
L380:
        ltgr %r2, %r2
        jgz L378
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -16(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -56(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
L378:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -16(%r11)
        jg L374
L375:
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
        jgnz L383
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
L383:
        ltgr %r2, %r2
        jgz L381
        lg %r2, -48(%r11)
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
        jgz L384
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_take
        aghi %r15, 8
L384:
        larl %r2, s_69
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
L381:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_lock
        aghi %r15, 8
        lg %r2, -48(%r11)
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
        lg %r2, -48(%r11)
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
        lg %r2, -48(%r11)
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
        lg %r2, -48(%r11)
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
        lg %r2, -48(%r11)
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
        larl %r1, g_OWNER
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        larl %r1, g_OWNER
        stg %r2, 0(%r1)
        larl %r2, s_70
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -48(%r11)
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
        larl %r2, s_71
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_72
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
f_drop:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -40
        lg %r2, 16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_find
        aghi %r15, 8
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
        jgz L386
        larl %r2, s_73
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
L386:
        lghi %r2, 0
        stg %r2, -16(%r11)
        lg %r2, -8(%r11)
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
        jgz L388
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 32
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_whose
        aghi %r15, 8
        stg %r2, -16(%r11)
L388:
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
        jgz L390
        larl %r2, s_74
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
L390:
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_leave
        aghi %r15, 8
        larl %r2, b_CAB
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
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
        stg %r2, -24(%r11)
L392:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 6, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L393
        lghi %r2, 0
        stg %r2, -32(%r11)
        lghi %r2, 5
        stg %r2, -40(%r11)
L394:
        lg %r2, -32(%r11)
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
        jgz L396
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
L395:
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -32(%r11)
        jg L394
L396:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 40
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L392
L393:
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        larl %r1, g_COUNT
        stg %r2, 0(%r1)
        larl %r2, s_75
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
f_trial:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -48
        larl %r1, g_TM_BYTES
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
        jgz L397
        larl %r2, s_76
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
L397:
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 100
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
        stg %r2, -8(%r11)
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1000
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
        stg %r2, -16(%r11)
        lghi %r2, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 64
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
        stg %r2, -24(%r11)
        larl %r2, s_77
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        brasl %r14, f_tm_list
        larl %r2, s_78
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_whose
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_79
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 9
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_hand
        aghi %r15, 16
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_whose
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_80
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_81
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_free
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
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
        jgz L399
        larl %r2, s_82
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        jg L400
L399:
        larl %r2, s_83
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
L400:
        larl %r2, s_84
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_end_call
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_85
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_86
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_find
        aghi %r15, 8
        stg %r2, -32(%r11)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        stg %r2, -40(%r11)
        brasl %r14, f_tm_largest
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_inside
        aghi %r15, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 40
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -48(%r11)
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        brasl %r14, f_tm_check
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_87
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 23886
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 229
        lg %r3, 0(%r15)
        aghi %r15, 8
        stc %r2, 0(%r3)
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_leave
        aghi %r15, 8
        lghi %r2, 9
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_leave
        aghi %r15, 8
        larl %r2, s_88
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        brasl %r14, f_tm_check
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_89
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        brasl %r14, f_tm_list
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
f_circuits:
        aghi %r15, -16
        lgr %r1, %r14
        stg %r1, 8(%r15)
        stg %r11, 0(%r15)
        lgr %r11, %r15
        aghi %r15, -88
        larl %r1, g_TM_BYTES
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
        jgz L401
        larl %r2, s_90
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
L401:
        larl %r2, s_91
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_new
        aghi %r15, 16
        stg %r2, -8(%r11)
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 6
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 6
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_run
        aghi %r15, 16
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_list
        aghi %r15, 8
        larl %r2, s_92
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_get
        aghi %r15, 16
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_93
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_get
        aghi %r15, 16
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_22
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 12
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_run
        aghi %r15, 16
        larl %r2, s_94
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_get
        aghi %r15, 16
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_95
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_get
        aghi %r15, 16
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_22
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_new
        aghi %r15, 16
        stg %r2, -16(%r11)
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 6
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 10
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_run
        aghi %r15, 16
        larl %r2, s_96
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -16(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_get
        aghi %r15, 16
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_22
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 64
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
        stg %r2, -24(%r11)
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 64
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
        stg %r2, -32(%r11)
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 64
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
        stg %r2, -40(%r11)
        lghi %r2, 0
        stg %r2, -48(%r11)
        lghi %r2, 8
        stg %r2, -80(%r11)
L403:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -80(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L405
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 5
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 255
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -48(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        sgr %r3, %r2
        lgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        stg %r2, 0(%r3)
L404:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -48(%r11)
        jg L403
L405:
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_new
        aghi %r15, 16
        stg %r2, -56(%r11)
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 13
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_run
        aghi %r15, 16
        lghi %r2, 0
        stg %r2, -64(%r11)
        lghi %r2, 0
        stg %r2, -48(%r11)
        lghi %r2, 8
        stg %r2, -88(%r11)
L406:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -88(%r11)
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 4, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L408
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -24(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -32(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 8
        lg %r3, 0(%r15)
        aghi %r15, 8
        msgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        lg %r3, 0(%r15)
        aghi %r15, 8
        xgr %r2, %r3
        lg %r3, 0(%r15)
        aghi %r15, 8
        cgr %r3, %r2
        lghi %r2, 1
        brc 8, . + 8
        lghi %r2, 0
        ltgr %r2, %r2
        jgz L409
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -64(%r11)
L409:
L407:
        lg %r2, -48(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -48(%r11)
        jg L406
L408:
        larl %r2, s_97
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -64(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_98
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -40(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_99
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -40(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 56
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_22
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_100
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 9
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        larl %r2, s_101
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_run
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
        ltgr %r2, %r2
        jgz L411
        larl %r2, s_102
        jg L412
L411:
        larl %r2, s_103
L412:
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 4
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 6
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_set
        aghi %r15, 40
        larl %r2, s_104
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_run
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
        ltgr %r2, %r2
        jgz L413
        larl %r2, s_102
        jg L414
L413:
        larl %r2, s_103
L414:
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 64
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 2
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 3
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_give
        aghi %r15, 40
        stg %r2, -72(%r11)
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        lg %r2, -72(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_put
        aghi %r15, 24
        larl %r2, s_105
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        lg %r2, -56(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_vt_run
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
        ltgr %r2, %r2
        jgz L415
        larl %r2, s_102
        jg L416
L415:
        larl %r2, s_103
L416:
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 7
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_leave
        aghi %r15, 8
        lghi %r2, 8
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_leave
        aghi %r15, 8
        larl %r2, s_106
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        brasl %r14, f_tm_check
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_107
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
L417:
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
        jgz L419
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
        larl %r2, s_40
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
L418:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L417
L419:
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
        larl %r2, s_108
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        lghi %r2, 0
        stg %r2, -8(%r11)
        larl %r1, g_COUNT
        lg %r2, 0(%r1)
        stg %r2, -24(%r11)
L420:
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
        jgz L422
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
        jgz L425
        lg %r2, -16(%r11)
        lg %r2, 0(%r2)
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_109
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
L425:
        ltgr %r2, %r2
        jgz L423
        larl %r2, s_40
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
        larl %r2, s_110
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_run
        aghi %r15, 16
L423:
L421:
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L420
L422:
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
L426:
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
        jgz L428
        jg L426
L428:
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
        jgz L430
        jg L427
L430:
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
        jgnz L434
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
L434:
        ltgr %r2, %r2
        jgz L432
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
        jgz L435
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
L435:
        jg L426
L432:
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
        jgz L439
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
L439:
        ltgr %r2, %r2
        jgz L437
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
L437:
        jg L426
L427:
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
L440:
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
        jgz L442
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
L442:
        ltgr %r2, %r2
        jgz L441
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L440
L441:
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
        jgz L443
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
L445:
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
        jgz L446
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L445
L446:
L443:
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
        jgz L447
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L447:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_111
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L449
        larl %r2, s_112
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_113
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_114
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_115
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_116
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_117
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_118
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_119
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_120
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_121
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_122
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_123
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_124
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
L449:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_125
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L451
        brasl %r14, f_listing
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L451:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_126
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L453
        brasl %r14, f_selftest
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L453:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_127
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L455
        lghi %r2, 0
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L455:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_128
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L457
        brasl %r14, f_room
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L457:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_129
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L459
        brasl %r14, f_load
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L459:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_130
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L461
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_drop
        aghi %r15, 8
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L461:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_131
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L463
        brasl %r14, f_tm_list
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L463:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_132
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L465
        brasl %r14, f_tm_check
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_107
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
L465:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_133
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L467
        brasl %r14, f_trial
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L467:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_134
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L469
        brasl %r14, f_circuits
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L469:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_135
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgnz L473
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_136
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
L473:
        ltgr %r2, %r2
        jgz L471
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
        jgz L474
        larl %r2, s_73
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        jg L475
L474:
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_136
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L476
        larl %r2, s_137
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
        larl %r2, s_138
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
        larl %r2, s_139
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
        jg L477
L476:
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
        jgz L478
        larl %r2, s_140
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        jg L479
L478:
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
L479:
L477:
L475:
        lghi %r2, 1
        lgr %r15, %r11
        lg %r11, 0(%r15)
        lg %r1, 8(%r15)
        lgr %r14, %r1
        aghi %r15, 16
        br %r14
L471:
        larl %r2, b_LINE
        stg %r2, -16(%r11)
        larl %r2, b_LINE
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_141
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_same
        aghi %r15, 16
        ltgr %r2, %r2
        jgz L480
        lg %r2, -8(%r11)
        stg %r2, -16(%r11)
L482:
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
        jgz L484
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
L484:
        ltgr %r2, %r2
        jgz L483
        lg %r2, -8(%r11)
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 1
        lg %r3, 0(%r15)
        aghi %r15, 8
        agr %r2, %r3
        stg %r2, -8(%r11)
        jg L482
L483:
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
        jgz L485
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
L485:
L480:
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
        jgz L487
        larl %r2, s_142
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
L487:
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
        larl %r2, s_143
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_144
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_145
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_146
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_147
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_144
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_148
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_149
        aghi %r15, -8
        stg %r2, 0(%r15)
        lghi %r2, 0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_put
        aghi %r15, 40
        larl %r2, s_150
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_151
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_152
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
        larl %r2, s_153
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_151
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_154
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
        larl %r2, s_155
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_151
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_156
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
        larl %r2, s_157
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_151
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_158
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
        larl %r2, s_159
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_151
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_160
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
        larl %r2, s_161
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_151
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_162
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
        larl %r2, s_163
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_151
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_164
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
        larl %r2, s_109
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_151
        aghi %r15, -8
        stg %r2, 0(%r15)
        larl %r2, s_165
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
        larl %r2, b_SLOTS
        aghi %r15, -8
        stg %r2, 0(%r15)
        lgfi %r2, 262144
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_tm_start
        aghi %r15, 16
        larl %r2, s_166
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r2, s_0
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_167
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
        larl %r2, s_168
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        larl %r2, s_169
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_puts
        aghi %r15, 8
        larl %r1, g_TM_BYTES
        lg %r2, 0(%r1)
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_putn
        aghi %r15, 8
        larl %r2, s_170
        aghi %r15, -8
        stg %r2, 0(%r15)
        brasl %r14, f_say
        aghi %r15, 8
        brasl %r14, f_selftest
L489:
        larl %r2, s_171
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
        jgz L491
        jg L490
L491:
        jg L489
L490:
        larl %r2, s_172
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
        .ascii "Trainman: memory nobody had was written to; the bank is cleared and given."; .byte 0
        .balign 2
s_2:
        .ascii "  Trainman has no memory to give on this machine."; .byte 0
        .balign 2
s_3:
        .ascii "  at "; .byte 0
        .balign 2
s_4:
        .ascii ": "; .byte 0
        .balign 2
s_5:
        .ascii " bytes, "; .byte 0
        .balign 2
s_6:
        .ascii "nobody's"; .byte 0
        .balign 2
s_7:
        .ascii "owner "; .byte 0
        .balign 2
s_8:
        .ascii ", code"; .byte 0
        .balign 2
s_9:
        .ascii ", data"; .byte 0
        .balign 2
s_10:
        .ascii ", code locked"; .byte 0
        .balign 2
s_11:
        .ascii ", ?"; .byte 0
        .balign 2
s_12:
        .ascii ", to the end of the call"; .byte 0
        .balign 2
s_13:
        .ascii ", to the end of the program"; .byte 0
        .balign 2
s_14:
        .ascii ", until given back"; .byte 0
        .balign 2
s_15:
        .ascii ", for good"; .byte 0
        .balign 2
s_16:
        .ascii ", no ticket"; .byte 0
        .balign 2
s_17:
        .ascii "  the bank at "; .byte 0
        .balign 2
s_18:
        .ascii ": its head was written over - the row cannot be walked past it."; .byte 0
        .balign 2
s_19:
        .ascii ": its end was written over (owner "; .byte 0
        .balign 2
s_20:
        .ascii " ran past what he was given)."; .byte 0
        .balign 2
s_21:
        .ascii "  memory nobody has was written to, at "; .byte 0
        .balign 2
s_22:
        .ascii "."; .byte 0
        .balign 2
s_23:
        .ascii "  the banks do not add up to the memory taken."; .byte 0
        .balign 2
s_24:
        .ascii "constant"; .byte 0
        .balign 2
s_25:
        .ascii "input"; .byte 0
        .balign 2
s_26:
        .ascii "and"; .byte 0
        .balign 2
s_27:
        .ascii "or"; .byte 0
        .balign 2
s_28:
        .ascii "xor"; .byte 0
        .balign 2
s_29:
        .ascii "not"; .byte 0
        .balign 2
s_30:
        .ascii "add"; .byte 0
        .balign 2
s_31:
        .ascii "sub"; .byte 0
        .balign 2
s_32:
        .ascii "less"; .byte 0
        .balign 2
s_33:
        .ascii "choose"; .byte 0
        .balign 2
s_34:
        .ascii "latch"; .byte 0
        .balign 2
s_35:
        .ascii "row and"; .byte 0
        .balign 2
s_36:
        .ascii "row or"; .byte 0
        .balign 2
s_37:
        .ascii "row xor"; .byte 0
        .balign 2
s_38:
        .ascii "row not"; .byte 0
        .balign 2
s_39:
        .ascii "?"; .byte 0
        .balign 2
s_40:
        .ascii "  "; .byte 0
        .balign 2
s_41:
        .ascii " of "; .byte 0
        .balign 2
s_42:
        .ascii " and "; .byte 0
        .balign 2
s_43:
        .ascii " = "; .byte 0
        .balign 2
s_44:
        .ascii ": an object with no socket (show it, or read its meta)."; .byte 0
        .balign 2
s_45:
        .ascii "Hello from an object of NinuxOS on "; .byte 0
        .balign 2
s_46:
        .ascii "Primes below 100:"; .byte 0
        .balign 2
s_47:
        .ascii "Fibonacci:"; .byte 0
        .balign 2
s_48:
        .ascii "1 + 2 + ... + 100 = "; .byte 0
        .balign 2
s_49:
        .ascii "Ten discs of Hanoi moved in "; .byte 0
        .balign 2
s_50:
        .ascii " moves."; .byte 0
        .balign 2
s_51:
        .ascii "functional objects"; .byte 0
        .balign 2
s_52:
        .ascii "Its letters in order: ["; .byte 0
        .balign 2
s_53:
        .ascii "]"; .byte 0
        .balign 2
s_54:
        .ascii "A word of this machine: "; .byte 0
        .balign 2
s_55:
        .ascii " bits. 7 * -6 = "; .byte 0
        .balign 2
s_56:
        .ascii ", 1 << 12 = "; .byte 0
        .balign 2
s_57:
        .ascii ", 30000 >> 3 = "; .byte 0
        .balign 2
s_58:
        .ascii ", 30000 // 7 = "; .byte 0
        .balign 2
s_59:
        .ascii ", 30000 % 7 = "; .byte 0
        .balign 2
s_60:
        .ascii ", 12 ^ 7 = "; .byte 0
        .balign 2
s_61:
        .ascii ", ~12 = "; .byte 0
        .balign 2
s_62:
        .ascii "This machine runs code only from where nothing can be written: no object can come later."; .byte 0
        .balign 2
s_63:
        .ascii "Trainman has no bank to give now."; .byte 0
        .balign 2
s_64:
        .ascii "An object that comes now is to lie at "; .byte 0
        .balign 2
s_65:
        .ascii "; "; .byte 0
        .balign 2
s_66:
        .ascii " bytes are free."; .byte 0
        .balign 2
s_67:
        .ascii "Send the object: two hex letters a byte, a full stop after the last."; .byte 0
        .balign 2
s_68:
        .ascii "That was too short to be an object."; .byte 0
        .balign 2
s_69:
        .ascii "Not taken: not an object made for this machine and the bank Trainman has for it (ask `room`), or the cabinet is full."; .byte 0
        .balign 2
s_70:
        .ascii "Taken into the cabinet: "; .byte 0
        .balign 2
s_71:
        .ascii ", "; .byte 0
        .balign 2
s_72:
        .ascii " bytes."; .byte 0
        .balign 2
s_73:
        .ascii "No such object in the cabinet."; .byte 0
        .balign 2
s_74:
        .ascii "That object is part of the seed itself: it does not leave."; .byte 0
        .balign 2
s_75:
        .ascii "Gone from the cabinet; its bank is nobody's again."; .byte 0
        .balign 2
s_76:
        .ascii "Trainman has no memory to give on this machine."; .byte 0
        .balign 2
s_77:
        .ascii "Three banks given: two to owner 7, one to owner 8."; .byte 0
        .balign 2
s_78:
        .ascii "An address inside the second is owner "; .byte 0
        .balign 2
s_79:
        .ascii "'s. The third is handed over: now owner "; .byte 0
        .balign 2
s_80:
        .ascii "'s."; .byte 0
        .balign 2
s_81:
        .ascii "Owner 7 asks for all there is: "; .byte 0
        .balign 2
s_82:
        .ascii "refused - a passenger gets a share of what is left, not all."; .byte 0
        .balign 2
s_83:
        .ascii "GIVEN - that is wrong."; .byte 0
        .balign 2
s_84:
        .ascii "The call of owner 7 ends: "; .byte 0
        .balign 2
s_85:
        .ascii " bank comes back."; .byte 0
        .balign 2
s_86:
        .ascii "Now owner 7 writes past the end of his bank, and somebody writes into memory nobody has:"; .byte 0
        .balign 2
s_87:
        .ascii " faults found."; .byte 0
        .balign 2
s_88:
        .ascii "Set right, and owners 7 and 9 leave: "; .byte 0
        .balign 2
s_89:
        .ascii " faults. The row now:"; .byte 0
        .balign 2
s_90:
        .ascii "Vatman has no memory to drive in on this machine."; .byte 0
        .balign 2
s_91:
        .ascii "A full adder written as a circuit - three inputs, five gates:"; .byte 0
        .balign 2
s_92:
        .ascii "1 + 1 + 1: sum "; .byte 0
        .balign 2
s_93:
        .ascii ", carry "; .byte 0
        .balign 2
s_94:
        .ascii "The same circuit with words in its inputs is as many adders as a word has bits: 12 and 10 give sums "; .byte 0
        .balign 2
s_95:
        .ascii ", carries "; .byte 0
        .balign 2
s_96:
        .ascii "A latch and an adder in a loop, driven ten ticks, count by 3: "; .byte 0
        .balign 2
s_97:
        .ascii "Two rows of memory XORed into a third where they lie, by one element: "; .byte 0
        .balign 2
s_98:
        .ascii " of 8 words right; the first is "; .byte 0
        .balign 2
s_99:
        .ascii ", the last "; .byte 0
        .balign 2
s_100:
        .ascii "Three circuits that must not run:"; .byte 0
        .balign 2
s_101:
        .ascii "  a link that points past the row: "; .byte 0
        .balign 2
s_102:
        .ascii "refused."; .byte 0
        .balign 2
s_103:
        .ascii "DRIVEN - that is wrong."; .byte 0
        .balign 2
s_104:
        .ascii "  a loop that goes through no latch: "; .byte 0
        .balign 2
s_105:
        .ascii "  a row that is another owner's bank: "; .byte 0
        .balign 2
s_106:
        .ascii "Owners 7 and 8 leave; the conductor finds "; .byte 0
        .balign 2
s_107:
        .ascii " faults in the row of banks."; .byte 0
        .balign 2
s_108:
        .ascii "Self-test: every program of the cabinet is called."; .byte 0
        .balign 2
s_109:
        .ascii "echo"; .byte 0
        .balign 2
s_110:
        .byte 0
        .balign 2
s_111:
        .ascii "help"; .byte 0
        .balign 2
s_112:
        .ascii "list            the objects of the cabinet"; .byte 0
        .balign 2
s_113:
        .ascii "show NAME       the DATA of an object, if it is a text"; .byte 0
        .balign 2
s_114:
        .ascii "meta NAME       its META"; .byte 0
        .balign 2
s_115:
        .ascii "NAME [text]     the object called through its socket (also: run NAME)"; .byte 0
        .balign 2
s_116:
        .ascii "selftest        every program called"; .byte 0
        .balign 2
s_117:
        .ascii "room            where an object that comes later is to lie"; .byte 0
        .balign 2
s_118:
        .ascii "load            an object taken from the serial line into the cabinet"; .byte 0
        .balign 2
s_119:
        .ascii "drop NAME       an object that came later leaves; its bank is given back"; .byte 0
        .balign 2
s_120:
        .ascii "banks           the whole memory, bank by bank: whose, what, until when"; .byte 0
        .balign 2
s_121:
        .ascii "check           every bank looked at: heads, ends, and what nobody has"; .byte 0
        .balign 2
s_122:
        .ascii "trainman        the conductor tried"; .byte 0
        .balign 2
s_123:
        .ascii "vatman          the driver of circuits in memory tried"; .byte 0
        .balign 2
s_124:
        .ascii "off             the machine stops"; .byte 0
        .balign 2
s_125:
        .ascii "list"; .byte 0
        .balign 2
s_126:
        .ascii "selftest"; .byte 0
        .balign 2
s_127:
        .ascii "off"; .byte 0
        .balign 2
s_128:
        .ascii "room"; .byte 0
        .balign 2
s_129:
        .ascii "load"; .byte 0
        .balign 2
s_130:
        .ascii "drop"; .byte 0
        .balign 2
s_131:
        .ascii "banks"; .byte 0
        .balign 2
s_132:
        .ascii "check"; .byte 0
        .balign 2
s_133:
        .ascii "trainman"; .byte 0
        .balign 2
s_134:
        .ascii "vatman"; .byte 0
        .balign 2
s_135:
        .ascii "show"; .byte 0
        .balign 2
s_136:
        .ascii "meta"; .byte 0
        .balign 2
s_137:
        .ascii "name:"; .byte 0
        .balign 2
s_138:
        .ascii "  type:"; .byte 0
        .balign 2
s_139:
        .ascii "  what:"; .byte 0
        .balign 2
s_140:
        .ascii "That object has no text as DATA (it is a program: type its name)."; .byte 0
        .balign 2
s_141:
        .ascii "run"; .byte 0
        .balign 2
s_142:
        .ascii "Not a word of the shell and not an object of the cabinet ('help' lists the words)."; .byte 0
        .balign 2
s_143:
        .ascii "readme"; .byte 0
        .balign 2
s_144:
        .ascii "text"; .byte 0
        .balign 2
s_145:
        .ascii "what this is"; .byte 0
        .balign 2
s_146:
        .ascii "The seed of NinuxOS: a cabinet of objects and a shell, from one source, on this machine."; .byte 0
        .balign 2
s_147:
        .ascii "rules"; .byte 0
        .balign 2
s_148:
        .ascii "the rules of the system"; .byte 0
        .balign 2
s_149:
        .ascii "Objects, not files. Open by presumption. Nothing between the user and what the machine can do."; .byte 0
        .balign 2
s_150:
        .ascii "hello"; .byte 0
        .balign 2
s_151:
        .ascii "app"; .byte 0
        .balign 2
s_152:
        .ascii "a greeting"; .byte 0
        .balign 2
s_153:
        .ascii "primes"; .byte 0
        .balign 2
s_154:
        .ascii "the primes below 100"; .byte 0
        .balign 2
s_155:
        .ascii "fib"; .byte 0
        .balign 2
s_156:
        .ascii "23 numbers of Fibonacci"; .byte 0
        .balign 2
s_157:
        .ascii "total"; .byte 0
        .balign 2
s_158:
        .ascii "1 + 2 + ... + 100"; .byte 0
        .balign 2
s_159:
        .ascii "hanoi"; .byte 0
        .balign 2
s_160:
        .ascii "ten discs moved, the moves counted"; .byte 0
        .balign 2
s_161:
        .ascii "sort"; .byte 0
        .balign 2
s_162:
        .ascii "the letters of a text put in order"; .byte 0
        .balign 2
s_163:
        .ascii "bits"; .byte 0
        .balign 2
s_164:
        .ascii "the word of this machine and its arithmetic"; .byte 0
        .balign 2
s_165:
        .ascii "what was typed, said back"; .byte 0
        .balign 2
s_166:
        .ascii "NinuxOS seed 0.4 - Functional Objects (DATA + META + SOCKETS) on "; .byte 0
        .balign 2
s_167:
        .ascii "Cabinet: "; .byte 0
        .balign 2
s_168:
        .ascii " objects. Type 'help'."; .byte 0
        .balign 2
s_169:
        .ascii "Trainman holds "; .byte 0
        .balign 2
s_170:
        .ascii " bytes of memory: every one of them lies in a bank."; .byte 0
        .balign 2
s_171:
        .ascii "ninux> "; .byte 0
        .balign 2
s_172:
        .ascii "The machine stops."; .byte 0
        .balign 8
load_end:

        .bss
b_SCCB: .skip 12288
b_CAB: .skip 640
b_LINE: .skip 80
b_WORK: .skip 32
b_SLOTS: .skip 262144
b_HEADBUF: .skip 80
g_SCLP_ON: .skip 8
g_KEYS: .skip 8
g_KEY_AT: .skip 8
g_TM_FROM: .skip 8
g_TM_BYTES: .skip 8
g_TM_FAULTS: .skip 8
g_VT_REFUSED: .skip 8
g_COUNT: .skip 8
g_MOVES: .skip 8
g_OWNER: .skip 8
boot_stack: .skip 65536
boot_stack_top: .skip 0
