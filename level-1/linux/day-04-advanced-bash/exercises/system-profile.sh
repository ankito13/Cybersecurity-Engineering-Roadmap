#!/bin/bash

if [[ $# -ne 2 ]]; then
    echo "Usage: $0 <name> <department>"
    exit 1
fi

echo "script name: $0"
echo "user name: $1"
echo "department: $2"
echo "host name: $(hostname)"
echo "current user: $(whoami)"
echo "date: $(date)"
echo "kernal: $(uname -r)"

echo "Total arguments: $#"


  #  /printf 'Arguments: %s\n' "$@"
