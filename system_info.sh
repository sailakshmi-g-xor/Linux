#!bin/bash
echo "======== SYSTEM INFORMATION ========"

echo "-------- OS Statistics --------"
cat /etc/os-release

echo "-------- RAM Statistics --------"
free -h

echo "-------- Free and Available Memory --------"
free -h | awk 'NR==2 {
	print "Free Memory:", $4
	print "Available Memory:", $7
}'

echo "-------- Mounted Disks --------"
df -h


echo "-------- Block Devices --------" 
lsblk

