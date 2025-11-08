#!/usr/bin/env bash
set -euo pipefail
prod_dir=$(ls -d out/target/product/* | head -n1)
img="$prod_dir/vendor.img"
if [ ! -f "$img" ]; then
  echo "vendor.img not found. Build first."; exit 1
fi
fastboot flash vendor "$img"
fastboot reboot
