#!/system/bin/sh

# Copyright (C) 2026 delvoryx
# SPDX-License-Identifier: GPL-3.0-only

echo "START_ADSP: Script started..." > /dev/kmsg

if [ -f "/sys/kernel/boot_adsp/ssr" ]; then
    echo "START_ADSP: Found SSR interface, starting..." > /dev/kmsg
    if echo 1 > /sys/kernel/boot_adsp/ssr 2>>/dev/kmsg; then
        echo "START_ADSP: SSR write successful." > /dev/kmsg
        setprop vendor.adsp.ready 1
        exit 0
    else
        echo "START_ADSP: SSR write failed!" > /dev/kmsg
    fi
fi

echo "START_ADSP: SSR not available, moving to remoteproc..." > /dev/kmsg

for proc_dir in /sys/class/remoteproc/remoteproc*; do
    [ -d "$proc_dir" ] || continue
    
    if [ -f "$proc_dir/name" ]; then
        read -r name < "$proc_dir/name"
        
        case "$name" in
            *adsp*)
                echo "START_ADSP: Target found: $name at $proc_dir" > /dev/kmsg
                read -r state < "$proc_dir/state"
                
                if [ "$state" = "offline" ]; then
                    echo "START_ADSP: Writing 'start'..." > /dev/kmsg
                    echo "start" > "$proc_dir/state" 2>>/dev/kmsg
                   2 
                    read -r state < "$proc_dir/state"
                    if [ "$state" = "running" ]; then
                        echo "START_ADSP: Success! State is now 'running'." > /dev/kmsg
                    else
                        echo "START_ADSP: Failed to start. State remains '$state'." > /dev/kmsg
                    fi
                else
                    echo "START_ADSP: Device is already '$state'." > /dev/kmsg
                fi
                break
                ;;
        esac
    fi
done

echo "START_ADSP: Initialization finished." > /dev/kmsg
setprop vendor.adsp.ready 1