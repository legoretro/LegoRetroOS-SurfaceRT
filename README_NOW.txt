
LegoRetroOS Surface RT ARM Starter

This is the REAL Surface RT direction, not i386/UTM.

Goal:
Build a Surface RT boot USB that loads:
- ARM Linux kernel zImage
- Surface RT device tree dtb
- LegoRetroOS initramfs
- fullscreen/text simulator launcher first

Output goal after build:
dist/surface-rt-usb/
  EFI/Boot/bootarm.efi
  startup.nsh
  zImage
  tegra30-microsoft-surface-rt-efi.dtb
  initramfs.cpio.gz

IMPORTANT:
This starter does not include bootarm.efi because that must come from the Surface RT boot files you already used.
Put your working bootarm.efi into:
bootfiles/EFI/Boot/bootarm.efi

Then run in Codespaces:
chmod +x scripts/*.sh
./scripts/00_install_tools.sh
./scripts/01_get_kernel.sh
./scripts/02_build_initramfs.sh
./scripts/03_build_surface_rt_kernel.sh
./scripts/04_make_usb_folder.sh

Then copy dist/surface-rt-usb to a FAT32 USB and boot Surface RT.
