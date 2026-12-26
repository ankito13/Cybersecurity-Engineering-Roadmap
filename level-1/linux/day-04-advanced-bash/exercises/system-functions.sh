#!/bin/bash

system_info() {
    echo "===== SYSTEM INFORMATION ====="
    hostname
    whoami
    uname -r
}

memory_info() {
    echo "===== MEMORY INFORMATION ====="
    free -h
}

disk_info() {
    echo "===== DISK INFORMATION ====="
    df -h /
}

system_info
memory_info
disk_info
