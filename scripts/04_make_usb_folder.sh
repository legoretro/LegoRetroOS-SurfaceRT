#!/usr/bin/env bash
set -e

rm -rf dist/surface-rt-usb
mkdir -p dist/surface-rt-usb/EFI/Boot

if [ -f bootfiles/EFI/Boot/bootarm.efi ]; then
  cp bootfiles/EFI/Boot/bootarm.efi dist/surface-rt-usb/EFI/Boot/bootarm.efi
else
  echo "MISSING: bootfiles/EFI/Boot/bootarm.efi"
  echo "Copy bootarm.efi from your known working Surface RT USB boot files."
fi

cp build/kernel/zImage dist/surface-rt-usb/zImage
cp build/initramfs.cpio.gz dist/surface-rt-usb/initramfs.cpio.gz

if [ -f build/kernel/tegra30-microsoft-surface-rt-efi.dtb ]; then
  cp build/kernel/tegra30-microsoft-surface-rt-efi.dtb dist/surface-rt-usb/tegra30-microsoft-surface-rt-efi.dtb
elif [ -f bootfiles/tegra30-microsoft-surface-rt-efi.dtb ]; then
  cp bootfiles/tegra30-microsoft-surface-rt-efi.dtb dist/surface-rt-usb/tegra30-microsoft-surface-rt-efi.dtb
else
  echo "MISSING DTB: tegra30-microsoft-surface-rt-efi.dtb"
fi

cat > dist/surface-rt-usb/startup.nsh <<'EOF'
fs0:
zImage initrd=initramfs.cpio.gz dtb=tegra30-microsoft-surface-rt-efi.dtb root=/dev/ram0 console=tty0 cpuidle.off=1
reset -s
EOF

echo "OK USB folder created: dist/surface-rt-usb"
find dist/surface-rt-usb -maxdepth 4 -type f -print
