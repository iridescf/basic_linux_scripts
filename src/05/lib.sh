function file_by_size {

    find "$1" -type f -exec du -h {} + | sort -rh | head -n 10 | awk '{print NR, $2, $1}' |
        while read -r num path size; do
            file_type=$(echo "$path" | awk -F / '{if (NF>1) {print $NF}}' | awk -F . '{if (NF>1) {print $NF}}') #$(file -b --mime-type "$path"| awk -F'/' '{print $2}')
            echo "$num - $path, $size, $file_type"
        done
}

function file_by_size_exec {
    find "$1" -type f -executable -exec du -h {} + | sort -rh | head -n 10 | awk '{print NR, $2, $1}' |
        while read -r num path size; do
            hesh=$(echo $(md5sum "$path") | awk '{print $1}')
            echo "$num - $path, $size, $hesh"
        done
}
