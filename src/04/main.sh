#!/bin/bash

source lib.sh

if [[ $# -ne 0 ]]; then
    echo "ERROR too much parameter. Run without parameters."
    exit 1
else
    . color.conf
    . default_check.sh
    . color.sh
    . info.sh
    . print.sh
fi
