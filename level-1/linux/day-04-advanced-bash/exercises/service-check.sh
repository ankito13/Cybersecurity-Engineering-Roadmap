#!/bin/bash

if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <service-name>"
    exit 1
fi

service="$1"

if systemctl is-active --quiet "$service"; then
    echo "[PASS] $service is active"
else
    echo "[WARNING] $service is not active"
fi
