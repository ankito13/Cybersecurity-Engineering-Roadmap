#!/bin/bash

count=1

while [[ $count -le 3 ]]; do
    echo "===== Health check $count ====="

    date
    uptime
    free -h

    count=$((count + 1))
    sleep 2
done
