#!/usr/bin/env bash
set -euo pipefail
source build/envsetup.sh
lunch ${1:-rabbit_car-userdebug}
m vendorimage -j"$(nproc)"
echo "Vendor image at: out/target/product/*/vendor.img"
