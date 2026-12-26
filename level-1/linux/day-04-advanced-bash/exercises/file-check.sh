#!/bin/bash

file="$1"

if  [[ -f "$file" ]]; then
    echo "File exist"
 
    if [[ -x "$file" ]]; then
        echo "file is executable"
    else
        echo "file is not executable"
    fi
else
    echo "file does not exist"
fi
