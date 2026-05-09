#!/usr/bin/env bash
set -e

K=external/linux

if [ ! -d "$K" ]; then
  echo "Missing kernel source. Run ./scripts/01_get_kernel.sh first"
  exit 1
fi

cd "$K"

export ARCH=arm
export CROSS_COMPILE=arm-linux-gnueabihf-

make tegra_defconfig

# LegoRetroOS minimum config
./scripts/config --enable CONFIG_BLK_DEV_INITRD || true
./scripts/config --enable CONFIG_DEVTMPFS || true
./scripts/config --enable CONFIG_DEVTMPFS_MOUNT || true
./scripts/config --enable CONFIG_FRAMEBUFFER_CONSOLE || true
./scripts/config --enable CONFIG_FB || true
./scripts/config --enable CONFIG_VT || true
./scripts/config --enable CONFIG_VT_CONSOLE || true
./scripts/config --enable CONFIG_INPUT_EVDEV || true
./scripts/config --enable CONFIG_USB || true
./scripts/config --enable CONFIG_USB_EHCI_HCD || true
./scripts/config --enable CONFIG_MMC || true
./scripts/config --enable CONFIG_MMC_SDHCI || true
./scripts/config --enable CONFIG_MMC_SDHCI_TEGRA || true

make olddefconfig

make -j"$(nproc)" zImage dtbs

cd ../..

mkdir -p build/kernel
cp external/linux/arch/arm/boot/zImage build/kernel/zImage

DTB_FOUND=""
for f in external/linux/arch/arm/boot/dts/nvidia/tegra30-microsoft-surface-rt-efi.dtb external/linux/arch/arm/boot/dts/tegra30-microsoft-surface-rt-efi.dtb; do
  if [ -f "$f" ]; then
    DTB_FOUND="$f"
    break
  fi
done

if [ -z "$DTB_FOUND" ]; then
  echo "DTB not found in mainline kernel."
  echo "You need to copy the Surface RT DTB from your working boot files into:"
  echo "bootfiles/tegra30-microsoft-surface-rt-efi.dtb"
else
  cp "$DTB_FOUND" build/kernel/tegra30-microsoft-surface-rt-efi.dtb
fi

echo "OK kernel build finished"
