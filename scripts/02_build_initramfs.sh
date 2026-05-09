#!/usr/bin/env bash
set -e

rm -rf build/initramfs
mkdir -p build/initramfs/{bin,sbin,etc,proc,sys,dev,tmp,root}

cp /bin/busybox build/initramfs/bin/busybox

cat > build/initramfs/init <<'EOF'
#!/bin/sh

mount -t proc none /proc
mount -t sysfs none /sys
mount -t devtmpfs none /dev 2>/dev/null || true

clear 2>/dev/null || true

echo "========================================"
echo "             LegoRetroOS"
echo "========================================"
echo ""
echo "Surface RT ARM boot test"
echo "Kernel: LegoRetro Kernel ARM"
echo "Mode: simulator launcher initramfs"
echo ""
echo "1. Little RBC"
echo "2. Pac-Man placeholder"
echo "3. Snake placeholder"
echo "4. System info"
echo ""

while true; do
  echo -n "Press 1-4: "
  read choice

  if [ "$choice" = "1" ]; then
    clear
    echo "Little RBC prototype"
    echo "Use this screen first. Graphics later."
    echo "Goal: RBC platformer / simulator."
    echo ""
  elif [ "$choice" = "2" ]; then
    clear
    echo "Pac-Man placeholder"
    echo "Arcade simulator slot."
    echo ""
  elif [ "$choice" = "3" ]; then
    clear
    echo "Snake placeholder"
    echo "Movement game slot."
    echo ""
  elif [ "$choice" = "4" ]; then
    clear
    echo "System Info"
    uname -a
    echo ""
    cat /proc/cpuinfo | head -20
    echo ""
  fi
done
EOF

chmod +x build/initramfs/init

cd build/initramfs
find . | cpio -H newc -o | gzip > ../initramfs.cpio.gz
cd ../..

echo "OK initramfs created: build/initramfs.cpio.gz"
