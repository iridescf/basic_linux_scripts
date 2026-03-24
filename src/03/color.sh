#!/bin/bash

case "$1" in
1) background_1="\033[107" ;;
2) background_1="\033[101" ;;
3) background_1="\033[102" ;;
4) background_1="\033[104" ;;
5) background_1="\033[105" ;;
6) background_1="\033[40" ;;
*)
    echo "Select a colour from 1 to 6"
    exit 1
    ;;

esac

case "$3" in
1) background_2="\033[107" ;;
2) background_2="\033[101" ;;
3) background_2="\033[102" ;;
4) background_2="\033[104" ;;
5) background_2="\033[105" ;;
6) background_2="\033[40" ;;
*)
    echo "Select a colour from 1 to 6"
    exit 1
    ;;

esac

case "$2" in
1) text_1="\033[97" ;;
2) text_1="\033[91" ;;
3) text_1="\033[92" ;;
4) text_1="\033[94" ;;
5) text_1="\033[95" ;;
6) text_1="\033[30" ;;
*)
    echo "Select a colour from 1 to 6"
    exit 1
    ;;

esac

case "$4" in
1) text_2="\033[97" ;;
2) text_2="\033[91" ;;
3) text_2="\033[92" ;;
4) text_2="\033[94" ;;
5) text_2="\033[95" ;;
6) text_2="\033[30" ;;
*)
    echo "Select a colour from 1 to 6"
    exit 1
    ;;

esac
