#!/bin/bash
# Task 4: Defensive Scripting (set -euo pipefail, Input Validation, Trap Cleanup)

# 1. Safety seatbelts
set -euo pipefail

# 2. Load our shared toolbox
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/lib/utils.sh"

# 3. Temp file variable + automatic cleanup trap
TEMP_FILE=""

cleanup() {
    if [ -n "$TEMP_FILE" ] && [ -f "$TEMP_FILE" ]; then
        rm -f "$TEMP_FILE"
        log_msg "INFO" "Cleanup: removed temporary file $TEMP_FILE"
    fi
}

on_interrupt() {
    log_msg "WARN" "Script interrupted by user! Cleaning up..."
    exit 130
}

trap cleanup EXIT
trap on_interrupt INT TERM

# 4. Validate user input ($1 = folder to inspect)
if [ $# -lt 1 ]; then
    log_msg "ERROR" "Missing target folder! Usage: $0 <directory_path>"
    exit 1
fi

TARGET_DIR="$1"

if [ "$TARGET_DIR" = "/" ]; then
    log_msg "ERROR" "Refusing to run on root directory '/' for safety."
    exit 1
fi

if [ ! -d "$TARGET_DIR" ]; then
    log_msg "ERROR" "Directory does not exist: $TARGET_DIR"
    exit 1
fi

if [ ! -r "$TARGET_DIR" ]; then
    log_msg "ERROR" "Directory is not readable: $TARGET_DIR"
    exit 1
fi

# 5. Safe work using a temporary file (auto-cleaned by trap!)
TEMP_FILE="$(mktemp)"
log_msg "INFO" "Scanning directory: $TARGET_DIR"
log_msg "INFO" "Created temporary working file: $TEMP_FILE"

find "$TARGET_DIR" -maxdepth 2 > "$TEMP_FILE"
ITEM_COUNT="$(wc -l < "$TEMP_FILE")"

log_msg "INFO" "Found $ITEM_COUNT items inside $TARGET_DIR"
log_msg "INFO" "Scan complete!"
