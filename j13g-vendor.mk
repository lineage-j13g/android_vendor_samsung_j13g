#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Samsung's firmware for the Wi-Fi and Bluetooth chip, and Spreadtrum's H.264
# decoder.  The names are the ones the kernel's own drivers ask for.
PRODUCT_COPY_FILES += \
    vendor/samsung/j13g/proprietary/firmware/brcm/brcmfmac43430-sdio.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/brcm/brcmfmac43430-sdio.bin \
    vendor/samsung/j13g/proprietary/firmware/brcm/brcmfmac43430-sdio.txt:$(TARGET_COPY_OUT_VENDOR)/firmware/brcm/brcmfmac43430-sdio.txt \
    vendor/samsung/j13g/proprietary/firmware/brcm/BCM43430A1.hcd:$(TARGET_COPY_OUT_VENDOR)/firmware/brcm/BCM43430A1.hcd

# Settings for the camera sensors, taken out of Samsung's camera library
PRODUCT_COPY_FILES += \
    vendor/samsung/j13g/proprietary/firmware/sr541.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/sr541.fw \
    vendor/samsung/j13g/proprietary/firmware/sr200pc20.fw:$(TARGET_COPY_OUT_VENDOR)/firmware/sr200pc20.fw

# Broadcom's GPS daemon and the library that Android's GPS service loads.
# What they miss in Android 9 is in sc7727s-common/gps.
PRODUCT_COPY_FILES += \
    vendor/samsung/j13g/proprietary/bin/gpsd:$(TARGET_COPY_OUT_VENDOR)/bin/gpsd \
    vendor/samsung/j13g/proprietary/lib/hw/gps.default.so:$(TARGET_COPY_OUT_VENDOR)/lib/hw/gps.default.so \
    vendor/samsung/j13g/proprietary/lib/libsprd_agps_agent.so:$(TARGET_COPY_OUT_VENDOR)/lib/libsprd_agps_agent.so

PRODUCT_PACKAGES += \
    libomx_avcdec_hw_sprd
