#!/system/bin/sh

# Copyright (C) 2026 delvoryx
# SPDX-License-Identifier: GPL-3.0-only

echo "START_ADSP: Script started..." > /dev/kmsg

if [ -f "/sys/kernel/boot_adsp/ssr" ]; then
    echo "START_ADSP: Found SSR interface, starting..." > /dev/kmsg
    echo 1 > /sys/kernel/boot_adsp/ssr
else
    echo "START_ADSP: SSR not found, moving to remoteproc..." > /dev/kmsg
fi

for proc_dir in /sys/class/remoteproc/remoteproc*; do
    if [ -f "$proc_dir/name" ]; then
        if grep -q "adsp" "$proc_dir/name"; then
            echo "START_ADSP: Found ADSP at $proc_dir, starting..." > /dev/kmsg
            echo "start" > "$proc_dir/state"
            break
        fi
    fi
done

echo "START_ADSP: Initialization finished. ADSP running.." > /dev/kmsg
setprop vendor.adsp.ready 1