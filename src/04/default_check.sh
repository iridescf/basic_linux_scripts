#!/bin/bash

if [[ $column1_background =~ ^[1-6]$ ]] && [[ $column1_font_color -ne $column1_background ]]; then
    column1_background_value=$column1_background
else
    column1_background=6
    column1_background_value="default"
fi

if [[ $column1_font_color =~ ^[1-6]$ ]] && [[ $column1_font_color -ne $column1_background ]]; then
    column1_font_color_value=$column1_font_color
else
    column1_font_color=1
    column1_font_color_value="default"
fi

if [[ $column2_background =~ ^[1-6]$ ]] && [[ $column2_font_color -ne $column2_background ]]; then
    column2_background_value=$column2_background
else
    column2_background=6
    column2_background_value="default"
fi

if [[ $column2_font_color =~ ^[1-6]$ ]] && [[ $column2_font_color -ne $column2_background ]]; then
    column2_font_color_value=$column2_font_color
else
    column2_font_color=1
    column2_font_color_value="default"
fi
