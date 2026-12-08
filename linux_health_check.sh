#!/bin/bash

echo "======================================="
echo "		LINUX HEALTH CHECK REPORT"
echo "======================================="

echo "Report Generated: $(date)"

echo ""
echo "1. HOSTNAME"
echo "---------------------------------------"
hostname

echo ""
echo "2. OS VERSION"
echo "---------------------------------------"
grep '^PRETTY_NAME=' /etc/os-release | cut -d '"' -f 2

echo ""
echo "3. KERNEL VERSION"
echo "---------------------------------------"
uname -r

echo ""
echo "4. CPU USAGE"
echo "---------------------------------------"

read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat

total1=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle1=$((idle + iowait))

sleep 1


read -r cpu user nice system idle iowait irq softirq steal rest < /proc/stat

total2=$((user + nice + system + idle + iowait + irq + softirq + steal))
idle2=$((idle + iowait))

total_diff=$((total2 - total1))
idle_diff=$((idle2 - idle1))

awk -v total="$total_diff" -v idle="$idle_diff" \
'BEGIN {
    if (total > 0)
        printf "CPU Usage: %.2f%%\n", 100 * (total-idle)/total;
    else
        print "CPU Usage: unavailable";
}'

echo ""
echo "5. MEMORY USAGE"
echo "----------------------------------------------"
free -h

free | awk '/^Mem:/ {
    printf "Memory Usage: %.2f%%\n", ($2-$7)/$2*100
}'

echo ""
echo "6. DISK USAGE"
echo "----------------------------------------------"
df -h

echo ""
echo "7. TOP 5 CPU CONSUMING PROCESSES"
echo "----------------------------------------------"
ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo ""
echo "8. MOUNTED FILESYSTEMS"
echo "----------------------------------------------"
findmnt -o TARGET,SOURCE,FSTYPE

echo ""
echo "9. IP ADDRESS"
echo "----------------------------------------------"
hostname -I

echo ""
echo "10. SYSTEM UPTIME"
echo "----------------------------------------------"
uptime -p

echo ""
echo "=============================================="
echo "       HEALTH CHECK COMPLETED"
echo "=============================================="

