#!/bin/bash

while true; do
    echo "===== SYSTEM HEALTH REPORT ====="
    date
    uptime
    free -h
    df -h /
    echo "================================"
    sleep 30
done
