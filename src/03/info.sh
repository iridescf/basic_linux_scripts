#!/bin/bash

HOSTNAME=$(hostname)
TIMEZONE="$(cat /etc/timezone) $(date +"%z")"
USER=$(whoami)
OS=$(hostnamectl | awk '/Operating System:/{print $3,$4,$5}')
DATE=$(date +"%d %b %4Y %T")
UPTIME=$(uptime -p)
UPTIME_SEC=$(cat /proc/uptime | awk '{print $1}')
IP=$(ip a | awk '/global /{print $2}')
MASK=$(ip -o -f inet addr show | awk '/scope global/ {split($4, a, "/"); mask=a[2]; for (i=1; i<=4; i++) {if (mask>=8) {printf "255"} else if (mask>0) {printf "%d", 256-(2^(8-mask))} else {printf "0"}; mask-=8; if (i<4) printf "."}; printf "\n"}')
GATEWAY=$(ip r | awk '/default /{print $3}')
RAM_TOTAL="$(free -m | awk '/Mem/{printf("%0.3f", $2 / 1024)}') GB"
RAM_USED="$(free -m | awk '/Mem/{printf("%0.3f", $3 / 1024)}') GB"
RAM_FREE="$(free -m | awk '/Mem/{printf("%0.3f", $4 / 1024)}') GB"
SPACE_ROOT="$(df -k | awk '/\/$/{printf("%0.3f", $2 / 1024)}') MB"
SPACE_ROOT_USED="$(df -k | awk '/\/$/{printf("%0.3f", $3 / 1024)}') MB"
SPACE_ROOT_FREE="$(df -k | awk '/\/$/{printf("%0.3f", $4 / 1024)}') MB"
