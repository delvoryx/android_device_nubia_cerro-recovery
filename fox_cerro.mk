#
# Copyright (C) 2025-2026 The OrangeFox Recovery Project
# Copyright (C) 2026 delvoryx
#
# SPDX-License-Identifier: GPL-3.0-only
#


# ==========================================
# Maintainer Info
# ==========================================
OF_MAINTAINER := delvoryx

# ==========================================
# Display & UI
# ==========================================
OF_SCREEN_H := 2480
OF_STATUS_H := 120
OF_STATUS_INDENT_LEFT := 60
OF_STATUS_INDENT_RIGHT := 60
OF_ALLOW_DISABLE_NAVBAR := 0
OF_HIDE_NOTCH := 1
OF_USE_GREEN_LED := 0

# ==========================================
# Decryption & Security
# ==========================================
OF_PATCH_AVB20 := 1
OF_FBE_METADATA_DECRYPT := 1
OF_ENABLE_FRP_ADDON := 1

# ==========================================
# A/B & Dynamic Partitions
# ==========================================
OF_AB_DEVICE_WITH_RECOVERY_PARTITION := 1
OF_DYNAMIC_FULL_SIZE := 12884901888
OF_NO_RELOAD_AFTER_DECRYPTION := 1
OF_VAB_ORS_WIPE_DATA_IS_FORMAT := 1

# ==========================================
# File System & Storage
# ==========================================
OF_FORCE_CASEFOLDING := 1
OF_FORCE_DATA_FORMAT_F2FS := 1
OF_UNBIND_SDCARD_F2FS := 1
OF_ENABLE_FS_COMPRESSION := 1
OF_USE_LZ4_COMPRESSION := 1
OF_WIPE_METADATA_AFTER_DATAFORMAT := 1

# ==========================================
# Build & Compatibility
# ==========================================
OF_FORCE_PREBUILT_KERNEL := 1
OF_NO_TREBLE_COMPATIBILITY_CHECK := 1
OF_USE_AIDL_BOOT_CONTROL := 1
OF_ENABLE_ALL_PARTITION_TOOLS := 1

# ==========================================
# Debug & Workarounds
# ==========================================
OF_WORKAROUND_BACKUP_BUG := 1
OF_DISPLAY_FORMAT_FILESYSTEMS_DEBUG_INFO := 1