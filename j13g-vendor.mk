#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

SC7727S_BRCM := vendor/samsung/j13g/proprietary/firmware/brcm
SC7727S_BRCM_OUT := $(TARGET_COPY_OUT_VENDOR)/firmware/brcm

# Wi-Fi: Cypress' firmware from linux-firmware, with the settings of this board.
# The names are the ones that the kernel's own driver asks for.
PRODUCT_COPY_FILES += \
    $(SC7727S_BRCM)/brcmfmac43430-sdio.bin:$(SC7727S_BRCM_OUT)/brcmfmac43430-sdio.bin \
    $(SC7727S_BRCM)/brcmfmac43430-sdio.clm_blob:$(SC7727S_BRCM_OUT)/brcmfmac43430-sdio.clm_blob \
    $(SC7727S_BRCM)/brcmfmac43430-sdio.txt:$(SC7727S_BRCM_OUT)/brcmfmac43430-sdio.txt \
    $(SC7727S_BRCM)/LICENCE.cypress:$(SC7727S_BRCM_OUT)/LICENCE.cypress

# Samsung's Wi-Fi firmware, only used with persist.vendor.wifi.stock_fw=1
PRODUCT_COPY_FILES += \
    $(SC7727S_BRCM)/stock/brcmfmac43430-sdio.bin:$(SC7727S_BRCM_OUT)/stock/brcmfmac43430-sdio.bin \
    $(SC7727S_BRCM)/brcmfmac43430-sdio.txt:$(SC7727S_BRCM_OUT)/stock/brcmfmac43430-sdio.txt

# Bluetooth: Samsung's.  The ones that are free to share are for boards with a
# crystal of 37.4 MHz, this one has 26 MHz.
PRODUCT_COPY_FILES += \
    $(SC7727S_BRCM)/BCM43430A1.hcd:$(SC7727S_BRCM_OUT)/BCM43430A1.hcd

# The tables and the small program that the codec chip loads to encode H.264
PRODUCT_COPY_FILES += \
    vendor/samsung/j13g/proprietary/firmware/sc8830-avcenc.bin:$(TARGET_COPY_OUT_VENDOR)/firmware/sc8830-avcenc.bin

# Broadcom's GPS daemon.  All that it talks to is open: sc7727s-common/gps.
PRODUCT_COPY_FILES += \
    vendor/samsung/j13g/proprietary/bin/gpsd:$(TARGET_COPY_OUT_VENDOR)/bin/gpsd
