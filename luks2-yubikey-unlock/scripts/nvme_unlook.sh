#!/bin/bash

declare -A STICKS=(
    ["nvme_stick500"]="2011xxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
)

TERM_CMD=$(command -v alacritty || command -v kitty || command -v xfce4-terminal || command -v x-terminal-emulator || command -v konsole || command -v gnome-terminal)

for dev in "${!STICKS[@]}"; do
    uuid="${STICKS[$dev]}"
    MOUNT_POINT="/mnt/$dev"
    if [ -e "/dev/disk/by-uuid/$uuid" ]; then
        if [ ! -e "/dev/mapper/$dev" ]; then
            CMD="sudo /usr/lib/systemd/systemd-cryptsetup attach $dev /dev/disk/by-uuid/$uuid none fido2-device=auto"
            if [ -t 0 ]; then
                $CMD
            else
                "$TERM_CMD" -e bash -c "$CMD"
            fi
        fi
        if [ -e "/dev/mapper/$dev" ] && ! mountpoint -q "$MOUNT_POINT"; then
            sudo /usr/bin/mount "/dev/mapper/$dev" "$MOUNT_POINT"
        fi
    fi
done
