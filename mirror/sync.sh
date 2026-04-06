#!/usr/bin/env bash
# sync.sh — Synchronises the ROS 2 apt repository from packages.ros.org.
# Executed by ros2-mirror.service (systemd oneshot, user=ros-mirror).

set -euo pipefail

MIRROR_DIR="/var/lib/ros-mirror/ros2/ubuntu"
LOG_DIR="/var/log/ros-mirror"
LOG_FILE="$LOG_DIR/sync.log"
LOCK_FILE="$LOG_DIR/sync.lock"
SOURCE="rsync://packages.ros.org/ros2-main/"

# ── Ensure log directory and file exist before any logging ────────────────────
mkdir -p "$LOG_DIR" "$MIRROR_DIR"
touch "$LOG_FILE"

log() {
    echo "[$(date -u '+%Y-%m-%dT%H:%M:%SZ')] $*" >> "$LOG_FILE"
    echo "[$(date -u '+%Y-%m-%dT%H:%M:%SZ')] $*"
}

# ── Prevent concurrent runs (flock-based, robust against stale lock files) ────
exec 9>"$LOCK_FILE"
if ! flock -n 9; then
    log "WARNING: Another sync is already running. Exiting."
    exit 0
fi

log "=== ROS 2 mirror sync started ==="
log "Source : $SOURCE"
log "Target : $MIRROR_DIR"

START_TIME=$(date +%s)

rsync \
    --archive \
    --verbose \
    --compress \
    --delete \
    --delete-after \
    --timeout=300 \
    --contimeout=30 \
    --stats \
    "$SOURCE" \
    "$MIRROR_DIR/" \
    >> "$LOG_FILE" 2>&1 \
    && {
        END_TIME=$(date +%s)
        log "=== Sync completed successfully in $(( END_TIME - START_TIME ))s ==="
        exit 0
    } || {
        END_TIME=$(date +%s)
        log "ERROR: rsync failed after $(( END_TIME - START_TIME ))s"
        exit 1
    }
