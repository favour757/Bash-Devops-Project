#!/bin/bash
# Task 3: Refactored Modular Health Monitor (Functions + Sourcing Library)

# 1. Load our reusable toolbox
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/lib/utils.sh"

# 2. Helper functions to gather metrics
get_disk_usage() {
    df -h / | awk 'NR==2 {print $5}' | sed 's/%//'
}

get_mem_usage() {
    free -m | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}'
}

# 3. Main function (accepts custom limits as $1 and $2, defaults to 80)
main() {
    local DISK_LIMIT="${1:-80}"
    local MEM_LIMIT="${2:-80}"
    local STATUS=0

    log_msg "INFO" "Starting modular health check..."

    local DISK="$(get_disk_usage)"
    local MEM="$(get_mem_usage)"

    check_threshold "Disk" "$DISK" "$DISK_LIMIT" || STATUS=1
    check_threshold "Memory" "$MEM" "$MEM_LIMIT" || STATUS=1

    log_msg "INFO" "Health check finished (status: $STATUS)."
    return "$STATUS"
}

main "$@"
