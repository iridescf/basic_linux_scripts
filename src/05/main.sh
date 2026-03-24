#!/bin/bash
START=$(date +%s.%N)
if [[ $# -ne 1 ]]; then
    echo "ERROR use one parameter to start"
    exit 1
fi
if [[ "$1" != */ ]]; then
    echo "ERROR Directory path must end with /"
    exit 1
fi
path=$1

if [[ -d $path ]]; then

    . info.sh
    echo "Total number of folders (including all nested ones) = ${dir_count}"
    echo "TOP 5 folders of maximum size arranged in descending order (path and size):"
    echo "${top_folders}"
    echo "Total number of files = ${files_count}"
    echo "Number of:"
    echo "Configuration files (with the .conf extension) = ${conf_files}"
    echo "Text files = ${text_files}"
    echo "Executable files = ${exec_files}"
    echo "Log files (with the extension .log) = ${log_files}"
    echo "Archive files = ${arc_files}"
    echo "Symbolic links = ${links}"

    . lib.sh

    echo "TOP 10 files of maximum size arranged in descending order (path, size and type):"

    file_by_size $path

    echo "TOP 10 executable files of the maximum size arranged in descending order (path, size and MD5 hash of file):"
    file_by_size_exec $path

    END=$(date +%s.%N)
    echo "Script execution time (in seconds) = " $(echo "$END $START" | awk '{printf "%.1lf", $1-$2}')
else
    echo "ERROR parameter is not a directory"
    exit 1

fi
