#!/bin/bash

LOG_FILE=${1:-/var/log/syslog}

echo "Monitoring log file: $LOG_FILE"

if [ ! -f "$LOG_FILE" ]; then
	echo "Error: Log file does not exist."
	exit 1
fi

if [ ! -r "$LOG_FILE" ]; then
	echo "Error: Log file is not readable."
	exit 1
fi

echo "Monitoring started...."
echo "Press Ctrl+C to stop..."

tail -n 0 -F "$LOG_FILE" | while IFS= read -r line
do
	if echo "$line" | grep -Eqi "error|failed|critical|warning"; then
	   echo "[Alert]:$(date '+%Y-%m-%d %H:%M:%S')"
	   echo "$line"
	fi
done
