#!/bin/sh
# build.sh - the guest's files (v3.2.61): Mesa (nouveau only, no LLVM), its libraries, nxgl, nxgpu, the init -> assets/guest/guestfs.cpio.xz
# Run on Ubuntu 24.04 as root. Mesa: Ubuntu's source (apt-get source mesa, 25.2.8), meson >= 1.4 (pip).
set -e
HERE=$(cd "$(dirname "$0")" && pwd)
W=${W:-/tmp/ninux-mesa}
mkdir -p "$W" && cd "$W"
[ -d mesa-25.2.8 ] || (apt-get source --download-only mesa && tar xf mesa_25.2.8.orig.tar.xz)
[ -d build ] || meson setup build mesa-25.2.8 -Dprefix=/usr -Dbuildtype=release -Dgallium-drivers=nouveau -Dvulkan-drivers= \
    -Dllvm=disabled -Dplatforms= -Dglx=disabled -Degl=enabled -Dgbm=enabled -Dgles1=disabled -Dgles2=enabled -Dopengl=true \
    -Dvalgrind=disabled -Dlibunwind=disabled -Dzstd=enabled -Dgallium-va=disabled -Dgallium-vdpau=disabled -Dvideo-codecs= \
    -Dlmsensors=disabled -Dxmlconfig=disabled
ninja -C build && rm -rf inst && DESTDIR="$W/inst" meson install -C build
M="$W/inst/usr"; L="$M/lib/x86_64-linux-gnu"; G="$W/guestfs"
rm -rf "$G"; mkdir -p "$G/usr/lib/x86_64-linux-gnu/gbm" "$G/lib64" "$G/usr/bin"
cp -a "$L"/lib*.so* "$G/usr/lib/x86_64-linux-gnu/"; cp "$L/gbm/dri_gbm.so" "$G/usr/lib/x86_64-linux-gnu/gbm/"
for l in libc.so.6 libm.so.6 libstdc++.so.6 libgcc_s.so.1 libz.so.1 libzstd.so.1 libdrm.so.2; do cp -L /lib/x86_64-linux-gnu/$l "$G/usr/lib/x86_64-linux-gnu/"; done
cp -L /lib64/ld-linux-x86-64.so.2 "$G/lib64/"
strip -s "$G"/usr/lib/x86_64-linux-gnu/*.so* "$G"/usr/lib/x86_64-linux-gnu/gbm/*.so || true
gcc -O2 -o "$G/usr/bin/nxgpu" "$HERE/nxgpu.c" -I"$M/include" -L"$L" -lEGL -lGLESv2 -lgbm -lm -Wl,-rpath-link,"$L" && strip "$G/usr/bin/nxgpu"
cp "$HERE/../init" "$G/init" && chmod 755 "$G/init"    # (v3.2.65: the newer init, over the one inside the kernel)
gcc -O2 -o "$G/usr/bin/nxgl" "$HERE/nxgl.c" -I"$M/include" -L"$L" -lEGL -lGLESv2 -lgbm -lm -Wl,-rpath-link,"$L" && strip "$G/usr/bin/nxgl"
(cd "$G" && find . | cpio -o -H newc --quiet | xz --check=crc32 -9) > "$HERE/../../../assets/guest/guestfs.cpio.xz"
