#!/bin/bash

# Suppress kernel messages from being displayed on the console
dmesg -n 1

# Parameters
MOUNT_DIR="/usb"
LOG_FILE="/tmp/usb-mount.log"
UUID="3000-1EEE"
DEVICE="/dev/disk/by-uuid/$UUID"  # Dynamically resolve the device

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" >> "$LOG_FILE"
}

check_health() {
    # Check the last 10 lines of the log file for repeated "Unmounted" messages
    last_lines=$(tail -n 10 "$LOG_FILE")
    unmount_count=$(echo "$last_lines" | grep -c "Unmounted")

    if [ "$unmount_count" -ge 10 ]; then  # You can adjust this threshold
        log "Detected repeated unmount errors. Forcing umount and restarting USB mount daemon ..."
        umount -l "$MOUNT_DIR"  # Lazy unmount to ensure no files are still in use
        sudo systemctl restart usb-auto-mount.service
    fi
}

restart_docker_container() {
    DOCKER_CONTAINER="photoprism"

    if docker ps --filter "name=$DOCKER_CONTAINER" --format '{{.Names}}' | grep -w "$DOCKER_CONTAINER" > /dev/null; then
        log "$DOCKER_CONTAINER is running. Restarting the container..."
        docker restart "$DOCKER_CONTAINER"
    fi
}

while true; do
    if [ -b "$DEVICE" ]; then
        if ! mountpoint -q "$MOUNT_DIR"; then
            mkdir -p "$MOUNT_DIR"
            mount -o iocharset=utf8 "$DEVICE" "$MOUNT_DIR"
            log "Mounted $DEVICE to $MOUNT_DIR"
            restart_docker_container
        fi
    else
        if mountpoint -q "$MOUNT_DIR"; then
            umount "$MOUNT_DIR"
            log "Unmounted $MOUNT_DIR because device was removed"
        fi
    fi

    check_health  # Run health check

    sleep 5  # Adjust polling interval
done
