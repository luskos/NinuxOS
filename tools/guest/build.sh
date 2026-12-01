#!/bin/sh
# build.sh - the guest Linux of NinuxOS (v3.2.52): assets/guest/bzImage, put in the cabinet as the object guestlinux.
# Linux 6.12 with tools/guest/linux.config (tinyconfig + 64-bit, the serial console, x2APIC, a hypervisor's guest, PCI,
# MSI, DRM and nouveau built in),
# its busybox inside (initramfs: tools/guest/init). Run on Linux, as root (the device nodes): sh tools/guest/build.sh
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
W=${W:-/tmp/ninux-guest}
mkdir -p "$W/initramfs/bin" "$W/initramfs/dev" "$W/initramfs/proc" "$W/initramfs/sys"
cp /bin/busybox "$W/initramfs/bin/"                       # (busybox-static)
for t in sh mount echo cat ls uname dmesg poweroff sleep cut grep sed basename readlink tail; do ln -sf busybox "$W/initramfs/bin/$t"; done
cp "$HERE/init" "$W/initramfs/init"; chmod +x "$W/initramfs/init"
if [ ! -d "$W/initramfs/lib/firmware/nvidia/gp107" ]; then               # v3.2.60: the card's firmware (Ubuntu's package)
    mkdir -p "$W/fw" && (cd "$W/fw" && apt-get download linux-firmware-nvidia-graphics && dpkg-deb -x linux-firmware-nvidia-graphics*.deb x)
    mkdir -p "$W/initramfs/lib/firmware/nvidia" && cp -rL "$W/fw/x/lib/firmware/nvidia/gp107" "$W/initramfs/lib/firmware/nvidia/"
    find "$W/initramfs/lib/firmware/nvidia/gp107" -name "*.zst" -exec zstd -d -q --rm {} \;
fi
[ -e "$W/initramfs/dev/console" ] || mknod -m 600 "$W/initramfs/dev/console" c 5 1
[ -e "$W/initramfs/dev/null" ] || mknod -m 666 "$W/initramfs/dev/null" c 1 3
[ -e "$W/initramfs/dev/kmsg" ] || mknod -m 600 "$W/initramfs/dev/kmsg" c 1 11
[ -d "$W/linux" ] || git clone --depth 1 --branch v6.12 https://github.com/torvalds/linux.git "$W/linux"
for p in "$HERE"/patches/*.patch; do                      # (v3.2.54: x2APIC with no MP table - patches/)
    git -C "$W/linux" apply --check "$p" 2>/dev/null && git -C "$W/linux" apply "$p"
done
sed "s#^CONFIG_INITRAMFS_SOURCE=.*#CONFIG_INITRAMFS_SOURCE=\"$W/initramfs\"#" "$HERE/linux.config" > "$W/linux/.config"
make -C "$W/linux" ARCH=x86_64 olddefconfig
make -C "$W/linux" ARCH=x86_64 -j"$(nproc)" bzImage
cp "$W/linux/arch/x86/boot/bzImage" "$HERE/../../assets/guest/bzImage"
python3 "$HERE/guest_syms.py" "$W/linux"                 # (v3.2.58: kernel/GuestSyms.kasm, System.map)
