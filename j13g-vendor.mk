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

PRODUCT_PACKAGES += \
    libomx_avcdec_hw_sprd
