#!/bin/bash

echo > memo_log.txt

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'  # No Color

total=$(free -m | awk '/Mem:/ {print $2}')
free=$(free -m | awk '/Mem:/ {print $4}')

free_percent=$(( 100 * free / total ))

if [ "$free_percent" -gt 20 ]; then
   echo -e "${GREEN} Memory free is above threshold: ${free_percent}% free" at $(date) on $(hostname -f) ${NC} >> memo_log.txt
else
   echo -e "${RED} Memory free is below threshold: ${free_percent}% free on $(date)" on $(hostname -f)  ${NC} >> memo_log.txt
fi

cat memo_log.txt

