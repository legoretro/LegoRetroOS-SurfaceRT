#!/usr/bin/env bash
set -e

IMG=dist/LegoRetroOS_SurfaceRT_USB.img
SIZE_MB=128

mkdir -p dist
rm -f "$IMG"
dd if=/dev/zero of="$IMG" bs=1M count=$SIZE_MB
mkfs.vfat -F 32 "$IMG"

mmd -i "$IMG" ::/EFI
mmd -i "$IMG" ::/EFI/Boot

mcopy -i "$IMG" dist/surface-rt-usb/startup.nsh ::
mcopy -i "$IMG" dist/surface-rt-usb/zImage ::
mcopy -i "$IMG" dist/surface-rt-usb/initramfs.cpio.gz ::
mcopy -i "$IMG" dist/surface-rt-usb/tegra30-microsoft-surface-rt-efi.dtb ::

mcopy -i "$IMG" dist/surface-rt-usb/EFI/Boot/bootarm.efi ::/EFI/Boot/bootarm.efi

gzip -k -f "$IMG"

echo "OK image created:"
ls -lh "$IMG" "$IMG.gz"
