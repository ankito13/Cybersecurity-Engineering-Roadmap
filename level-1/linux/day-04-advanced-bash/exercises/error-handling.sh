#!/bin/bash

check_file() {
    local file="$1"

    if [[ -f "$file" ]]; then
        echo "[PASS] File exists"
        return 0
    else
        echo "[ERROR] File unavailable"
        return 1
    fi
}

check_file /etc/passwd
echo "Function status: $?"

check_file /nonexistent-file
echo "Function status: $?"

echo "Script completed"
