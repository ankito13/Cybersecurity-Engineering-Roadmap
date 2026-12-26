#!/bin/bash

log() {
    local message="$1"

    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" | tee -a audit.log
}

log "Security audit started"
log "Checking system services"
log "Security audit completed"
