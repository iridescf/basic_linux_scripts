#!/bin/bash

array_names=("HOSTNAME" "TIMEZONE" "USER" "OS" "DATE" "UPTIME" "UPTIME_SEC" "IP" "MASK" "GATEWAY" "RAM_TOTAL" "RAM_USED" "RAM_FREE" "SPACE_ROOT" "SPACE_ROOT_USED" "SPACE_ROOT_FREE")
array_values=("${HOSTNAME}" "${TIMEZONE}" "${USER}" "${OS}" "${DATE}" "${UPTIME}" "${UPTIME_SEC}" "${IP}" "${MASK}" "${GATEWAY}" "${RAM_TOTAL}" "${RAM_USED}" "${RAM_FREE}" "${SPACE_ROOT}" "${SPACE_ROOT_USED}" "${SPACE_ROOT_FREE}")

for i in "${!array_names[@]}"; do
    name="${array_names[$i]}"
    value="${array_values[$i]}"
    echo -e "\033[${text_1}m\033[${background_1}m${name}\033[0m = \033[${text_2}m\033[${background_2}m${value}\033[0m"
done

printf "\n"
echo "Column 1 background = $column1_background_value ($(color_name $column1_background))"
echo "Column 1 font color = $column1_font_color_value ($(color_name $column1_font_color))"
echo "Column 2 background = $column2_background_value ($(color_name $column2_background))"
echo "Column 2 font color = $column2_font_color_value ($(color_name $column2_font_color))"
