#!/bin/bash

check_service() {
    local service="$1"

    if systemctl is-active --quiet "$service"; then
        echo "[PASS] $service is active"
    else
        echo "[WARNING] $service is not active"
    fi
}

check_service cron.service
check_service ssh.service
check_service health-monitor.service

