#!/usr/bin/env bash
set -e

sudo apt update
sudo apt install -y \
  git build-essential bc bison flex libssl-dev libelf-dev \
  gcc-arm-linux-gnueabihf binutils-arm-linux-gnueabihf \
  u-boot-tools device-tree-compiler \
  busybox-static cpio gzip rsync dosfstools mtools

echo "OK tools installed"
