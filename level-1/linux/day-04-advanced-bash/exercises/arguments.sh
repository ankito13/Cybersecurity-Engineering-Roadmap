#!/bin/bash

echo "Script name: $0"
echo "First argumnet: $1"
echo "Second argumnet: $2"
echo "Total argumnet: $#"


printf 'Argument: %s\n' "$@"
