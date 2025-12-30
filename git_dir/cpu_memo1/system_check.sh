#!/bin/bash
echo > output_log.txt
echo > server-out.txt
RED='\033[0;31m'
GREEN='\033[0;32m'
Y='\033[0;33m'
B='\033[0;34m'
NC='\033[0m'  # No Color

## This cript is not for AIX and Soladarise server 

echo "1)Check the CPU status "
echo "2)Check the memo status"

read -p "Enter your choice [1/2]: " choice
if [ "$choice" -eq 1 ]; then
        for sn in `cat list`
        do
        if ping -c 2 "$sn" > /dev/null 2>&1 ; then
        echo -e "${GREEN}$sn is connected ${NC}"
        echo "******==Command output on $sn server==******"
        sudo ssh root@$sn < /home/sskumar/cpu_memo/new_cpu.sh >> server-out.txt
        else
                echo -e "${RED}$sn is not-connected${NC}"
                echo -e "${Y}******************************************************${NC}"
        fi
       done
elif [ "$choice" -eq 2 ]; then
        for sn in `cat list`
        do
        if ping -c 2 "$sn" > /dev/null 2>&1 ; then
        echo -e "${GREEN}$sn is connected ${NC}"
        echo "******==Command output on $sn server==******"
        sudo ssh root@$sn < /home/sskumar/cpu_memo/new_memo.sh >> server-out.txt
        else
                echo -e "${RED}$sn is not-connected${NC}"
                echo -e "${Y}******************************************************${NC}"
        fi
done
fi
cat server-out.txt
