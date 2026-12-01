# guest_syms.py LINUX_DIR - the numbers NinuxOS needs to read the guest's tasks out of its memory (v3.2.58)
#
# From the built guest kernel: init_task, _stext, _etext (System.map), and in a task_struct the offsets of tasks,
# __state, comm and thread.sp (asm-offsets.c, made for a moment with four lines more, then put back as it was).
# Writes kernel/GuestSyms.kasm (included by kernel/GuestLinux.kasm) and tools/guest/System.map.
import os, re, shutil, subprocess, sys

linux = sys.argv[1]
here = os.path.dirname(os.path.abspath(__file__))
root = os.path.dirname(os.path.dirname(here))
sm = {}
for line in open(os.path.join(linux, 'System.map')):
    a, t, n = line.split()[:3]
    sm[n] = int(a, 16)
src = os.path.join(linux, 'arch', 'x86', 'kernel', 'asm-offsets.c')
keep = open(src).read()
add = ('\tOFFSET(NX_tasks, task_struct, tasks);\n\tOFFSET(NX_comm, task_struct, comm);\n'
       '\tOFFSET(NX_state, task_struct, __state);\n\tOFFSET(NX_sp, task_struct, thread.sp);\n')
try:
    open(src, 'w').write(keep.replace('static void __used common(void)\n{', 'static void __used common(void)\n{\n' + add, 1))
    subprocess.run(['make', '-C', linux, 'ARCH=x86_64', 'arch/x86/kernel/asm-offsets.s'], check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    out = open(os.path.join(linux, 'arch', 'x86', 'kernel', 'asm-offsets.s')).read()
finally:
    open(src, 'w').write(keep)
off = {m.group(1): int(m.group(2)) for m in re.finditer(r'->NX_(\w+) \$(\d+)', out)}
text = f"""; GuestSyms.kasm - made by tools/guest/guest_syms.py from the guest's kernel as it is built (assets/guest/bzImage)
GL_INIT_TASK  equ 0x{sm['init_task']:016x}
GL_T_TASKS    equ {off['tasks']}
GL_T_STATE    equ {off['state']}
GL_T_COMM     equ {off['comm']}
GL_T_SP       equ {off['sp']}
GL_TEXT_LO    equ 0x{sm['_stext']:016x}
GL_TEXT_HI    equ 0x{sm['_etext']:016x}
"""
open(os.path.join(root, 'kernel', 'GuestSyms.kasm'), 'w').write(text)
shutil.copy(os.path.join(linux, 'System.map'), os.path.join(here, 'System.map'))
print(text)
