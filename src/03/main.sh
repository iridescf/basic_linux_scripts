#!/bin/bash

if [[ $# -ne 4 ]]; then
    echo "Four colour parameters are required to start. Colours: 1 — white, 2 — red, 3 — green, 4 — blue, 5 – purple, 6 — black. Try again."
    exit 1
else
    if [ $1 -ne $2 ] && [ $3 -ne $4 ]; then
        . color.sh
        . info.sh
        . print.sh
    else
        echo "The colour of the text matches the background."
        exit 1
    fi
fi
