#!/bin/bash

if [[ $# -ne 0 ]]; then
    echo "ERROR too much parameter. Run without parameters."
    exit 1
else
    . info.sh
    . print.sh
    read -p "Save the output information to a file? Press Y/y to save." answ
    if [ "$answ" == "y" ] || [ "$answ" == "Y" ]; then
        file=$(date +"%d_%m_%y_%H_%M_%S")
        . print.sh >$file.status
        exit 0
    fi
fi
