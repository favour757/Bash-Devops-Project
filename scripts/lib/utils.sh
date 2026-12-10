#!/bin/bash
# Shared Function Library (Task 3)

# Function 1: Print a clean timestamped log message
# Ingredients: $1 = Level (INFO/WARN/ERROR), $2 = Message
log_msg() {
    local LEVEL="$1"
    local MESSAGE="$2"
    local TIME="$(date '+%Y-%m-%d %H:%M:%S')"
    echo "[$TIME] [$LEVEL] $MESSAGE"
}

# Function 2: Compare any usage number against a limit
# Ingredients: $1 = Metric Name, $2 = Current Value, $3 = Limit
check_threshold() {
    local NAME="$1"
    local VALUE="$2"
    local LIMIT="$3"

    if [ "$VALUE" -ge "$LIMIT" ]; then
        log_msg "WARN" "$NAME usage is ${VALUE}% (limit: ${LIMIT}%)"
        return 1
    else
        log_msg "INFO" "$NAME usage is healthy at ${VALUE}% (limit: ${LIMIT}%)"
        return 0
    fi
}
