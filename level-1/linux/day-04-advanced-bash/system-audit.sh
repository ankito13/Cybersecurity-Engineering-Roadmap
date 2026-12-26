#!/bin/bash

set -uo pipefail
umask 077

passed=0
warnings=0

system_info() {
    echo "===== SYSTEM INFORMATION ====="
    echo "Hostname: $(hostname)"
    echo "User: $(whoami)"
    echo "Kernel: $(uname -r)"
    echo "Date: $(date)"
}

resource_info() {
    echo "===== RESOURCE USAGE ====="
    uptime
    free -h
    df -h /
}

run_check() {
    local label="$1"
    shift

    if "$@"; then
        echo "[PASS] $label"
        passed=$((passed + 1))
    else
        echo "[WARNING] $label"
        warnings=$((warnings + 1))
    fi
}

check_service() {
    local service="$1"

    systemctl is-active --quiet -- "$service"
}

check_ssh() {
    local config

    if ! config=$(sudo -n sshd -T); then
        echo "Unable to inspect SSH configuration" >&2
        return 1
    fi

    if grep -Fxq "permitrootlogin no" <<< "$config" &&
       grep -Fxq "passwordauthentication no" <<< "$config" &&
       grep -Fxq "kbdinteractiveauthentication no" <<< "$config" &&
       grep -Fxq "pubkeyauthentication yes" <<< "$config"; then
        return 0
    else
        return 1
    fi
}

check_firewall() {
    local status

    if ! status=$(sudo -n ufw status verbose); then
        echo "Unable to inspect firewall" >&2
        return 1
    fi

    grep -Fxq "Status: active" <<< "$status"
}

main() {
    system_info
    resource_info

    echo "===== SECURITY CHECKS ====="

    run_check "System health" systemctl is-system-running --quiet

    for service in cron.service health-monitor.service ssh.socket; do
        run_check "$service" check_service "$service"
    done

    run_check "SSH security settings" check_ssh
    run_check "UFW firewall" check_firewall

    echo "===== AUDIT SUMMARY ====="
    echo "Total checks: $((passed + warnings))"
    echo "Passed: $passed"
    echo "Warnings: $warnings"

    if [[ $warnings -gt 0 ]]; then
        return 1
    fi

    return 0
}

mkdir -p reports || exit 3

report=$(mktemp "reports/audit-$(date '+%Y%m%d-%H%M%S')-XXXXXX.log") || exit 3

main 2>&1 | tee "$report"

statuses=("${PIPESTATUS[@]}")

if [[ ${statuses[1]} -ne 0 ]]; then
    echo "Failed to save report" >&2
    exit 3
fi

echo "Report saved: $report"

exit "${statuses[0]}"
