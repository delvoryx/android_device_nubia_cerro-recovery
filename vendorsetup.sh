#
# Copyright (C) 2020-2025 The OrangeFox Recovery Project
# Copyright (C) 2026 delvoryx
#
# SPDX-License-Identifier: GPL-3.0-only

# ==========================================
# Device Definition
# ==========================================
FDEVICE="cerro"
export ALLOW_MISSING_DEPENDENCIES=true

# ==========================================
# Device Detection Function
# ==========================================
fox_get_target_device() {
    local chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
    if [ -n "$chkdev" ]; then
        FOX_BUILD_DEVICE="$FDEVICE"
    else
        chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
        [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
    fi
}

# Auto-detect device if no arguments provided
if [ -z "$1" ] && [ -z "$FOX_BUILD_DEVICE" ]; then
    fox_get_target_device
fi

# ==========================================
# Device-Specific Configuration
# ==========================================
if [ "$1" = "$FDEVICE" ] || [ "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then

    # --- Locale & A/B Settings ---
    export LC_ALL="C"
    export FOX_AB_DEVICE=1
    export FOX_VIRTUAL_AB_DEVICE=1
    export FOX_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
    export FOX_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"

    # --- Binary Tools ---
    export FOX_USE_TAR_BINARY=1
    export FOX_USE_SED_BINARY=1
    export FOX_USE_GREP_BINARY=1
    export FOX_USE_BUSYBOX_BINARY=1
    export FOX_USE_DATE_BINARY=1
    export FOX_USE_LZ4_BINARY=1
    export FOX_USE_ZSTD_BINARY=1
    export FOX_USE_XZ_UTILS=1
    export FOX_USE_PATCHELF_BINARY=1
    export FOX_USE_FSCK_EROFS_BINARY=1
    export FOX_USE_DMSETUP=1
    
    # --- Root Managers ---
    export FOX_USE_UPDATED_MAGISKBOOT=1
    export FOX_MOVE_MAGISK_INSTALLER_TO_RAMDISK=1
    export FOX_ENABLE_KERNELSU_SUPPORT=1
	export FOX_ENABLE_KERNELSU_NEXT_SUPPORT=1
	export FOX_ENABLE_SUKISU_SUPPORT=1

    # --- Build Type & Add-ons ---
    export FOX_VANILLA_BUILD=1
    export FOX_DELETE_AROMAFM=1
    export FOX_ENABLE_APP_MANAGER=1
fi