# Inherit a real base product for your device. Example uses generic car:
# $(call inherit-product, device/generic/car/aosp_car.mk)

# PRODUCT_NAME := rabbit_car
# PRODUCT_DEVICE := generic_car
# PRODUCT_BRAND := rabbit
# PRODUCT_MANUFACTURER := rabbit

# Pull in our vendor content
# include vendor/rabbit/build/common.mk



# Try AAOS base if present; otherwise fall back to AOSP emulator x86_64.
ifneq (,$(wildcard device/generic/car/aosp_car.mk))
  $(call inherit-product, device/generic/car/aosp_car.mk)
  PRODUCT_DEVICE := generic_car
else ifneq (,$(wildcard device/generic/goldfish/aosp_x86_64.mk))
  $(call inherit-product, device/generic/goldfish/aosp_x86_64.mk)
  PRODUCT_DEVICE := aosp_x86_64
else ifneq (,$(wildcard build/make/target/product/generic_x86_64.mk))
  $(call inherit-product, build/make/target/product/generic_x86_64.mk)
  PRODUCT_DEVICE := generic_x86_64
else
  $(error "No suitable base product found. Sync an AAOS tree (device/generic/car) or use goldfish aosp_x86_64/generic_x86_64.")
endif

PRODUCT_NAME := rabbit_car
PRODUCT_BRAND := rabbit
PRODUCT_MANUFACTURER := rabbit

# Pull in our vendor content
include vendor/rabbit/build/common.mk

