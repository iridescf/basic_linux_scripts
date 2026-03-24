#!/bin/bash

if [[ $# -ne 1 ]]; then
    echo "Error. one parameter is needed to run."
    exit 1
else
    if [[ $1 =~ ^[+-]?[0-9]+(\.[0-9]+)?$ ]]; then
        echo "Error. parameter should not be a number."
        exit 1
    else
        echo $1
        exit 0
    fi
fi
