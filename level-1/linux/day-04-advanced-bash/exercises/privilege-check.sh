#!/bin/bash

if [[ $(id -u) -eq 0 ]]; then
     echo "running as root"
else
     echo "running as a normal user"
fi
