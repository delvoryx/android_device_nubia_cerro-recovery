#
# Copyright (C) 2023 The Android Open Source Project
# Copyright (C) 2026 delvoryx
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/nubia/cerro

# Inherit from device.mk configuration
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# Configure base.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Configure core_64_bit_only.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)

# Configure Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)

# Configure virtual_ab compression.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression.mk)

# Configure emulated_storage.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Configure twrp common.mk
$(call inherit-product, vendor/twrp/config/common.mk)

# some OrangeFox-specific settings
$(call inherit-product, $(LOCAL_PATH)/fox_cerro.mk)

# Release name
PRODUCT_RELEASE_NAME := cerro

## Device identifier
PRODUCT_DEVICE := cerro
PRODUCT_MANUFACTURER := ZTE
PRODUCT_BRAND := Nubia
PRODUCT_MODEL := Nubia Z60
PRODUCT_NAME := twrp_$(PRODUCT_DEVICE)

# Assert
TARGET_OTA_ASSERT_DEVICE := cerro,nx721j,NX721J

# Theme
TW_STATUS_ICONS_ALIGN := center