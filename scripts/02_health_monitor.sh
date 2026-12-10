#!/bin/bash
# Task 2: System Health Monitor (Disk, Memory, Processes + Thresholds + Exit Codes)

# 1. Set warning limits (thresholds)
DISK_LIMIT=80
MEM_LIMIT=80
STATUS=0

echo "=== System Health Check ($(date '+%Y-%m-%d %H:%M:%S')) ==="

# 2. Capture Disk usage % into a variable & check exit code ($?)
DISK_USAGE="$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')"
if [ $? -ne 0 ]; then
    echo "[ERROR] Failed to check disk usage"
    exit 1
fi

# 3. Capture Memory usage % and Process count into variables
MEM_USAGE="$(free -m | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')"
PROC_COUNT="$(ps aux | wc -l)"

echo "Disk Usage:    ${DISK_USAGE}% (Limit: ${DISK_LIMIT}%)"
echo "Memory Usage:  ${MEM_USAGE}% (Limit: ${MEM_LIMIT}%)"
echo "Processes:     ${PROC_COUNT}"

# 4. Compare usage against limits using if statements
if [ "$DISK_USAGE" -ge "$DISK_LIMIT" ]; then
    echo "[WARNING] Disk usage is too high!"
    STATUS=1
else
    echo "[OK] Disk usage is healthy."
fi

if [ "$MEM_USAGE" -ge "$MEM_LIMIT" ]; then
    echo "[WARNING] Memory usage is too high!"
    STATUS=1
else
    echo "[OK] Memory usage is healthy."
fi

# 5. Report final exit code (0 = healthy, 1 = warning)
exit "$STATUS"
