# vendor/rabbit/products/rabbit_x86_64.mk

# Prefer Cuttlefish (if present in tree)
ifneq (,$(wildcard device/google/cuttlefish/products/aosp_cf_x86_64_phone.mk))
  $(call inherit-product, device/google/cuttlefish/products/aosp_cf_x86_64_phone.mk)
  PRODUCT_DEVICE := cf_x86_64_phone

# Else prefer classic goldfish emulator (x86_64)
else ifneq (,$(wildcard device/generic/goldfish/aosp_x86_64.mk))
  $(call inherit-product, device/generic/goldfish/aosp_x86_64.mk)
  PRODUCT_DEVICE := aosp_x86_64

# Else fall back to generic_x86_64 (older trees)
else ifneq (,$(wildcard build/make/target/product/generic_x86_64.mk))
  $(call inherit-product, build/make/target/product/generic_x86_64.mk)
  PRODUCT_DEVICE := generic_x86_64

# Else try ARM64 emulator (some manifests only ship these)
else ifneq (,$(wildcard device/generic/goldfish/aosp_arm64.mk))
  $(call inherit-product, device/generic/goldfish/aosp_arm64.mk)
  PRODUCT_DEVICE := aosp_arm64

# Last resort: generic_arm64
else ifneq (,$(wildcard build/make/target/product/generic_arm64.mk))
  $(call inherit-product, build/make/target/product/generic_arm64.mk)
  PRODUCT_DEVICE := generic_arm64

# Nothing matched → instruct to sync an emulator base
else
  $(error "No emulator base found. Sync Cuttlefish (device/google/cuttlefish) or Goldfish (device/generic/goldfish), or use Fix B to attach vendor to an existing product.")
endif

PRODUCT_NAME := rabbit_x86_64
PRODUCT_BRAND := rabbit
PRODUCT_MANUFACTURER := rabbit

# Pull in your vendor content (apps, overlays, XMLs)
include vendor/rabbit/build/common.mk

