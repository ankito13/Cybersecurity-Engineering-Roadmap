#!/bin/bash
for service in cron.service ssh.service health-monitor.service; do
    echo "Checking $service"

    if systemctl is-active --quiet "$service"; then
         echo "[PASS] $service is active"
    else 
         echo "[WARNING] $service is not active"
    fi

done
