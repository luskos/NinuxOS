# The GPU path - a small Linux as NinuxOS's guest, to draw (started v3.2.47)

The owner's choice of 30 November 2026: batch 4 set aside, the GPU first ("heavy now for 3D").

NinuxOS is the HOST. It turns on the processor's VT-x, gives a small Linux a block of memory of its own and
hands it the NVIDIA card directly. The Intel graphics stay with NinuxOS for the screen. Linux, the GUEST, runs
NVIDIA's driver and a small render server (later llama.cpp for LLMs). The two talk through memory both see:
NinuxOS writes a scene (meshes, places, the camera) or a prompt; Linux draws and leaves the finished frame
there; NinuxOS copies it to its screen (about 1 - 2 ms for 1920 x 1080).

Not used: gpu-unlock (github.com/Zagitta/gpu-unlock) - a Linux module that lifts NVIDIA's half-speed FP16/BF16
on RTX 20/30/40 under NVIDIA's own driver; it drives nothing, and the Y520's GTX 1050 (Pascal) is not among them.

## Steps

1. **v3.2.47 - `guest`: can this machine do it?** Processor (VT-x, locked by the BIOS or not, EPT, VPID,
   unrestricted guest), the IOMMU (ACPI DMAR: its units and what each guards, memory kept back), the graphics on
   the PCI bus (screen or 3D only, BARs, MSI / MSI-X), a PCI Express port with nothing behind it (a card powered
   off). Kept in the object gpu_check. Kernel: hw services 30 cpuid, 31 the VT-x registers, 32 an ACPI table.
   *The Y520's answer (v3.2.47)*: VT-x ON, EPT with 2 MB / 1 GB pages, VPID, unrestricted guest; IOMMU yes (unit 1
   guards the Intel graphics 0.2.0, unit 2 everything else; RMRR 0x8AD72000-0x8AD91FFF and 0x8D800000-0x8FFFFFFF);
   Intel HD 630 at 0.2.0 - the NVIDIA card not on the bus. v3.2.48 looks for it (DEVEN, bus 0, the ACPI port).
   *With the BIOS on 'discrete'*: GTX 1050 Ti (10DE:1C8C) at PCI 1.0.0, 3D only; `guest` says YES.
2. **VMX on, one empty guest.** (v3.2.49: `guest test`, kernel/Guest.kasm, the guest tools/guest/hello16.asm) - **works on the Y520**: 93 exits answered, VMXOFF clean. VMXON, a VMCS, EPT over a block of memory; a guest of a few instructions that
   writes to a port and stops (a VM exit seen and answered). Tested in Bochs (built with VMX and EPT) - QEMU here
   has no KVM and cannot emulate VT-x - then on the Y520.
3. **Linux starts as the guest.** (v3.2.50: `guest linux`, kernel/GuestLinux.kasm; the guest tools/guest/ -> assets/guest/bzImage) - **works on the Y520**. A bzImage loaded straight (its boot protocol, no BIOS in the guest), a serial
   port emulated for its console, the timer and interrupts; its memory first at the same addresses it sees
   (so the card's own reads and writes land right even without the IOMMU), the IOMMU after.
4. **The card handed over.** 4a (v3.2.51): `guest vbios` - its VBIOS from ACPI _ROM, kept as gpu_vbios. 4b (v3.2.52): VT-d - the
   card's own reads and writes kept inside the guest's memory (every other device passed through). 4c (v3.2.52): its config
   space, its BARs mapped, its MSI given to the guest (kernel/GuestGpu.kasm); nouveau in the guest, the VBIOS as an initrd. Its BARs mapped into the guest, its interrupts (MSI) passed in; if the firmware
   keeps it powered off, the ACPI method that powers it run first (acpi run).
5. **The guest image.** 5a (v3.2.60): the card's firmware (nvidia/gp107) in the guest - nouveau's graphics engine.
   5b (v3.2.61): the 3D test - Mesa (nouveau, no LLVM) and nxgl in the stick's guest area (sector 0xB800); every frame
   shown on NinuxOS's screen (port 0xEC, the frame at guest-physical 0x1F000000). **v3.2.62: the cube seen on the Y520 -
   3D drawn by the GTX 1050 Ti for NinuxOS, 168 frames a second with every frame read back.** A minimal Linux with NVIDIA's driver for Pascal (the 580 line) and a render server
   (EGL, headless); built here, carried as an object.
6. **The ring between them.** Scene in, frame out; a PyTon library (`guestgpu`) a program uses: the first 3D
   program drawn by the GTX 1050 on the NinuxOS screen.

## v3.2.64: the guest on a core of its own

`guest start` prepares the guest's memory on the first core, then the first free other core takes the guest
(kernel/GuestCore.kasm). VT-x runs there, the card's MSI goes to that core, and the VMX-preemption timer gives an
exit every millisecond. `guest status` shows the counters and the last lines of the log; `guest stop` ends it.
Next: the `gpu` library for PyTon programs.

## v3.2.65: the `gpu` library

On a core of its own the guest runs nxgpu (tools/guest/nxgl/nxgpu.c) instead of the cube test. A program builds a
scene with pyton/gpu.ptn (`g3_scene`, `g3_camera`, `g3_turn`, `g3_move`, `g3_cube`, `g3_tri`) and `g3_draw` hands it
to the kernel (+0x118, 0x21), which writes it into the guest's memory at 0x1F001000; nxgpu draws it on the card and
leaves the picture at 0x1F400000, and the kernel copies it into the program's picture. Gpu3d is the example.
Next: textures and a vertex buffer kept in the guest (send a model once, then only its moves), zero-copy frames.

## v3.2.66: models kept on the card

nxgpu keeps up to 64 models as vertex buffers (MODEL / DRAW / FREE), has a free eye (VIEW) and fog (FOG). A program
sends a model once (`g3_model`) and then only `g3_show` in each scene; `g3_start()` changes if the servant started
again and the models must be sent anew. MarsCraft (apps/MarsCraft.asmo) is the first program built on it.
Next: textures, and the picture written straight into the program's memory (no copy by the kernel).
