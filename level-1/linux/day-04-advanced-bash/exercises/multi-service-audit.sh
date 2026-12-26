#!/bin/bash

if [[ $# -lt 1 ]]; then
    echo "Usage: $0 <service-name> ..."
    exit 2
fi

set -o pipefail

mkdir -p reports || exit 3

timestamp=$(date '+%Y%m%d-%H%M%S')
report="reports/audit-$timestamp-$$.log"

log() {
    local message="$1"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" | tee -a "$report"
}

log "===== SERVICE AUDIT =====" || exit 3
log "Hostname: $(hostname)" || exit 3

check_service() {
    local service="$1"

    if systemctl is-active --quiet "$service"; then
        log "[PASS] $service" || exit 3
        return 0
    else
        log "[WARNING] $service" || exit 3
        return 1
    fi
}


passed=0
warnings=0



for service in "$@"; do
    if check_service "$service"; then
     passed=$((passed +1))
    # Increment passed counter
else
     warnings=$((warnings +1))
    # Increment warnings counter
fi

done

log "===== AUDIT SUMMARY =====" || exit 3
log "Total services: $#" || exit 3
log "Passed: $passed" || exit 3
log "Warnings: $warnings" || exit 3

echo "Report saved: $report"
echo "Total arguments: $#"
echo "pass: $passed, warn: $warnings"

if [[ $warnings -gt 0 ]]; then
    exit 1
else
    exit 0
fi

