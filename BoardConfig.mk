#
# Copyright (C) 2024 The Android Open Source Project
# Copyright (C) 2024 SebaUbuntu's TWRP device tree generator
# Copyright (C) 2026 delvoryx
#
# SPDX-License-Identifier: Apache-2.0
#

# ==========================================
# Device Path & Build Settings
# ==========================================
DEVICE_PATH := device/nubia/cerro
ALLOW_MISSING_DEPENDENCIES := true

# ==========================================
# Architecture & CPU
# ==========================================
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 := 
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := kryo300

# ==========================================
# Power & Performance
# ==========================================
ENABLE_CPUSETS := true
ENABLE_SCHEDBOOST := true

# ==========================================
# Bootloader & Platform
# ==========================================
PRODUCT_PLATFORM := pineapple
TARGET_BOOTLOADER_BOARD_NAME := pineapple
TARGET_NO_BOOTLOADER := true
TARGET_USES_UEFI := true
TARGET_BOARD_PLATFORM := pineapple
TARGET_BOARD_PLATFORM_GPU := qcom-adreno750
QCOM_BOARD_PLATFORMS += nubia_sm8650
BOARD_USES_QCOM_HARDWARE := true
TARGET_OTA_ASSERT_DEVICE := NX721J,PQ83A01,cerro

# ==========================================
# Kernel & Boot Image
# ==========================================
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_HEADER_ARCH := arm64
BOARD_KERNEL_IMAGE_NAME := kernel
BOARD_BOOT_HEADER_VERSION := 4
BOARD_BOOTIMG_HEADER_VERSION := 4
BOARD_KERNEL_PAGESIZE := 4096
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)
BOARD_MKBOOTIMG_ARGS += --pagesize $(BOARD_KERNEL_PAGESIZE)
BOARD_BOOTCONFIG := video=vfb:640x400,bpp=32,memsize=3072000 nosoftlockup
BOARD_KERNEL_CMDLINE := video=vfb:640x400,bpp=32,memsize=3072000 nosoftlockup

BOARD_USES_RECOVERY_AS_BOOT :=
BOARD_MOVE_RECOVERY_RESOURCES_TO_VENDOR_BOOT :=
 
BOARD_USES_GENERIC_KERNEL_IMAGE := true
BOARD_EXCLUDE_KERNEL_FROM_RECOVERY_IMAGE := true
BOARD_MOVE_GSI_AVB_KEYS_TO_VENDOR_BOOT := true

# Prebuilt Kernel
#TARGET_FORCE_PREBUILT_KERNEL := true
#ifeq ($(TARGET_FORCE_PREBUILT_KERNEL),true)
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/kernel
#endif

# DTB
#BOARD_INCLUDE_DTB_IN_BOOTIMG := true
#BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilt
#TARGET_PREBUILT_DTB := $(DEVICE_PATH)/prebuilt/dtb.img

# DTBO
#BOARD_INCLUDE_DTBO_IN_BOOTIMG := true
#BOARD_PREBUILT_DTBOIMAGE_DIR := $(DEVICE_PATH)/prebuilt
#BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilt/dtbo.img

# Ramdisk
BOARD_RAMDISK_USE_LZ4 := true

# ==========================================
# A/B Updater & Partitions
# ==========================================
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS := \
    aop \
    aop_config \
    bluetooth \
    boot \
    cpucp \
    cpucp_dtb \
    devcfg \
    dsp \
    dtbo \
    featenabler \
    hyp \
    imagefv \
    init_boot \
    keymaster \
    modem \
    odm \
    product \
    pvmfw \
    qupfw \
    recovery \
    shrm \
    spuservice \
    system \
    system_dlkm \
    system_ext \
    tz \
    uefi \
    uefisecapp \
    vbmeta \
    vbmeta_system \
    vendor \
    vendor_boot \
    vendor_dlkm \
    xbl \
    xbl_config \
    xbl_ramdump

# ==========================================
# AVB & Security
# ==========================================
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3

BOARD_AVB_RECOVERY_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_RECOVERY_ALGORITHM := SHA256_RSA2048
BOARD_AVB_RECOVERY_ROLLBACK_INDEX := $(PLATFORM_SECURITY_PATCH_TIMESTAMP)
BOARD_AVB_RECOVERY_ROLLBACK_INDEX_LOCATION := 1

# ==========================================
# Partition Sizes & Dynamic Partitions
# ==========================================
BOARD_PROPERTY_OVERRIDES_SPLIT_ENABLED := true
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 104857600
BOARD_SUPER_PARTITION_SIZE := 12884901888  # TODO: Fix hardcoded value
BOARD_SUPER_PARTITION_GROUPS := qti_dynamic_partitions
BOARD_QTI_DYNAMIC_PARTITIONS_SIZE := 12880707584  # TODO: Fix hardcoded value
BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST := system system_ext product vendor vendor_dlkm odm

BOARD_PARTITION_LIST := $(call to-upper, $(BOARD_QTI_DYNAMIC_PARTITIONS_PARTITION_LIST))
$(foreach p, $(BOARD_PARTITION_LIST), $(eval BOARD_$(p)IMAGE_FILE_SYSTEM_TYPE := erofs))
$(foreach p, $(BOARD_PARTITION_LIST), $(eval TARGET_COPY_OUT_$(p) := $(call to-lower, $(p))))

# ==========================================
# File Systems
# ==========================================
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := f2fs
TARGET_USERIMAGES_USE_F2FS := true
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_EROFS := true
TARGET_USES_MKE2FS := true
TW_ENABLE_FS_COMPRESSION := true
BOARD_RECOVERY_FORMAT_DB_FS := true
BOARD_SKIP_F2FS_SLOAD := true
BOARD_HAS_NO_REAL_SDCARD := true
TW_ALLOW_ANY_RECOVERY_IN_FSTAB := true
TW_SKIP_ADDITIONAL_FSTAB := true

# ==========================================
# Display
# ==========================================
TW_THEME := portrait_hdpi
TARGET_SCREEN_HEIGHT  := 2480
TARGET_SCREEN_WIDTH   := 1116
TARGET_SCREEN_DENSITY := 400
TW_FRAMERATE := 120
TARGET_RECOVERY_PIXEL_FORMAT := "RGBX_8888"

# ==========================================
# Crypto & Encryption
# ==========================================
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_CRYPTO_FBE_V2 := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
BOARD_USES_METADATA_PARTITION := true
BOARD_USES_QCOM_FBE_DECRYPTION := true
TW_USE_FSCRYPT_POLICY := 2


# ==========================================
# Android Version & Security Patch
# ==========================================
PLATFORM_VERSION := 99.87.36
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)

# ==========================================
# TWRP Tools & Utilities
# ==========================================
TW_INCLUDE_REPACKTOOLS := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_LIBRESETPROP := true
TW_INCLUDE_LPDUMP := true
TW_INCLUDE_LPTOOLS := true
TW_USE_TOOLBOX := true
TW_NO_EXFAT_FUSE := true
TW_INCLUDE_NTFS_3G := true
TW_INCLUDE_FUSE_NTFS := true
TW_INCLUDE_F2FS := true
TW_INCLUDE_F2FS_TOOLS := true

# ==========================================
# Debug & Logging
# ==========================================
TARGET_USES_LOGD := true
TWRP_INCLUDE_LOGCAT := true
TARGET_RECOVERY_DEVICE_MODULES += debuggerd
TARGET_RECOVERY_DEVICE_MODULES += strace
RECOVERY_BINARY_SOURCE_FILES += $(TARGET_OUT_EXECUTABLES)/debuggerd
RECOVERY_BINARY_SOURCE_FILES += $(TARGET_OUT_EXECUTABLES)/strace

# ==========================================
# TWRP UI, Device Specifics & Haptics
# ==========================================
BOARD_HAS_LARGE_FILESYSTEM := true
TW_MAX_BRIGHTNESS := 2047
TW_DEFAULT_BRIGHTNESS := 800
TW_NO_SCREEN_BLANK := true
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_BRIGHTNESS_PATH := "/sys/class/backlight/panel0-backlight/brightness"
TW_EXTRA_LANGUAGES := true
TARGET_RECOVERY_QCOM_RTC_FIX := true
TW_EXCLUDE_APEX := true
TW_HAS_EDL_MODE := true
TW_INCLUDE_FASTBOOTD := true
TW_BACKUP_EXCLUSIONS := /data/fonts
TW_CUSTOM_CPU_TEMP_PATH := "/sys/class/thermal/thermal_zone35/temp"
TW_DEVICE_VERSION := cerro

TW_SUPPORT_INPUT_AIDL_HAPTICS := true
TW_SUPPORT_INPUT_AIDL_HAPTICS_FQNAME := "IVibrator/default"
TW_SUPPORT_INPUT_AIDL_HAPTICS_FIX_OFF := true
TW_USE_SERIALNO_PROPERTY_FOR_DEVICE_ID := true