#!/bin/bash

echo "======== SERVICE HEALTH CHECK ========"
echo "Date: $(date)"
echo "Hostname: $(hostname)"

services=()
echo "Enter service names that you want to check (type 'done' to finish):"

while true; do
	read -p "Service: " input_service
	if [[ "$input_service" == "done" ]]; then
		break
	fi

	if [[ -n "$input_service" ]]; then
		services+=("$input_service")
	fi
done

failed=0

for service in "${services[@]}"
do
	echo "Checking $service.........."
	status=$(systemctl is-active "$service" 2>/dev/null)
	if [ "$status" = "active" ]; then
		echo "[HEALTHY] $service is running."

	elif [ "$status" = "inactive" ]; then
		echo "[WARNING] $service is inactive."
        	failed=1

    	elif [ "$status" = "failed" ]; then
        	echo "[CRITICAL] $service has failed."
        	failed=1

    	else
        	echo "[UNKNOWN] $service is unavailable or its status cannot be determined."
        	failed=1

    	fi
	echo "....................................."
done

exit "$failed"
