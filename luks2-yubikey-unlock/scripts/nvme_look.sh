#!/bin/bash

STICKS=("nvme_stick500")

for dev in "${STICKS[@]}"; do
    MOUNT_POINT="/mnt/$dev"
    if mountpoint -q "$MOUNT_POINT"; then
        sudo /usr/bin/umount "$MOUNT_POINT" || continue
    fi
    if [ -e "/dev/mapper/$dev" ]; then
        sudo /usr/lib/systemd/systemd-cryptsetup detach "$dev"
    fi
done
