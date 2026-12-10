#!/bin/bash

BASE_DIR="demo-workspace"
TIMESTAMP="$(date '+%Y%m%d_%H%M%S')"

mkdir -p "$BASE_DIR/config" "$BASE_DIR/logs"
echo "Folders ready! Time is: $TIMESTAMP"
CONFIG_FILE="$BASE_DIR/config/app.conf"
LOG_FILE="$BASE_DIR/logs/setup_${TIMESTAMP}.log"

if [ -f "$CONFIG_FILE" ]; then
    echo "[SKIP] Config already exists: $CONFIG_FILE"
else
    touch "$CONFIG_FILE"
    echo "APP_NAME=DevOpsAutomation" > "$CONFIG_FILE"
    echo "ENVIRONMENT=dev" >> "$CONFIG_FILE"
    echo "[CREATED] Config file: $CONFIG_FILE"
fi

touch "$LOG_FILE"
echo "Setup ran at $TIMESTAMP" > "$LOG_FILE"
echo "[CREATED] Log file: $LOG_FILE"
