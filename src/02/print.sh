#!/bin/bash

array_names=("HOSTNAME" "TIMEZONE" "USER" "OS" "DATE" "UPTIME" "UPTIME_SEC" "IP" "MASK" "GATEWAY" "RAM_TOTAL" "RAM_USED" "RAM_FREE" "SPACE_ROOT" "SPACE_ROOT_USED" "SPACE_ROOT_FREE")
array_values=("${HOSTNAME}" "${TIMEZONE}" "${USER}" "${OS}" "${DATE}" "${UPTIME}" "${UPTIME_SEC}" "${IP}" "${MASK}" "${GATEWAY}" "${RAM_TOTAL}" "${RAM_USED}" "${RAM_FREE}" "${SPACE_ROOT}" "${SPACE_ROOT_USED}" "${SPACE_ROOT_FREE}")

for i in "${!array_names[@]}"; do
    name="${array_names[$i]}"
    value="${array_values[$i]}"
    echo ${name} = ${value}
done

