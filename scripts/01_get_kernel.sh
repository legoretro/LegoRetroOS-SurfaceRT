#!/usr/bin/env bash
set -e

mkdir -p external

if [ ! -d external/linux ]; then
  git clone --depth=1 https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git external/linux
fi

echo "OK kernel source ready at external/linux"
