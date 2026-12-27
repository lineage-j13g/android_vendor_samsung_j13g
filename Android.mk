#
# Copyright (C) 2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),j13g)

include $(CLEAR_VARS)
LOCAL_MODULE := libomx_avcdec_hw_sprd
LOCAL_SRC_FILES := proprietary/lib/libomx_avcdec_hw_sprd.so
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_SUFFIX := .so
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_OWNER := samsung
LOCAL_VENDOR_MODULE := true
include $(BUILD_PREBUILT)

endif
