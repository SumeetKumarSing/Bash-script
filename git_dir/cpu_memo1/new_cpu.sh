#!/bin/bash
RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m'
echo > cpu_idle_log.txt

# Extract the idle percentage (the 8th field in top output)
idle=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | sed 's/,//' | cut -d. -f1)

#logs check
if [ "$idle" -gt 89 ]; then
    echo -e "${GREEN} CPU free is above threshold: ${idle}% free" at $(date) on $(hostname -f) ${NC} >> cpu_idle_log.txt
else
    echo -e "${RED} CPU free is below threshold: ${idle}% free on $(date)" on $(hostname -f)  ${NC} >> cpu_idle_log.txt
fi

cat cpu_idle_log.txt
