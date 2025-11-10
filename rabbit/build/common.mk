# Limit Soong scan to our vendor namespace
PRODUCT_SOONG_NAMESPACES += vendor/rabbit

# Packages we ship on /vendor
PRODUCT_PACKAGES += \
    CarLauncher \
    CarLauncherNoCardsRRO \
    SystemUIOverlay \
    RabbitScalableUiOnePanel \
    CarLauncherNoCardsRRO \
    
# Emulator configuration
PRODUCT_COPY_FILES += \
     vendor/rabbit/device/portrait/p316/emulator/config.ini:config.ini

# Vendor-side configs
PRODUCT_COPY_FILES += \
    vendor/rabbit/proprietary/etc/permissions/rabbit-privapp-permissions.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/rabbit-privapp-permissions.xml \
#     vendor/rabbit/proprietary/etc/sysconfig/rabbit-hiddenapi-whitelist.xml:$#(TARGET_COPY_OUT_VENDOR)/etc/sysconfig/rabbit-hiddenapi-whitelist.xml

