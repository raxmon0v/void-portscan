#!/bin/bash

read -rp "Ip address: " ip
read -rp "Starting port: " start
read -rp "Ending port: " end

total=$(( end - start + 1 ))
open_ports=0

printf "\n"
printf "Starting VOID portscan at $(date)\n"
printf "This tool is designed to search for open TCP ports."

printf "\n"
printf "\n"
printf "Target: $ip"

printf "\n"
printf "\n"

for (( port=$start; port<=$end; port++ )); do
	if ( : > "/dev/tcp/$ip/$port" ) 2>/dev/null; then
		printf '\r\033[2K  %d - OPEN\n' "$port"
		open_ports+=1
	fi
	percent=$((port * 100 / total))
	printf '\r\033[2K\033[38;5;208m%3d%% [Scanning ports...]\033[0m' "$percent"
done

if (( open_ports == 0 )); then
	printf '\r\033[2K\033[38;5;208m%3d%% [Finished - No open ports found]\033[0m' "$percent"
else
	printf '\r\033[2K\033[38;5;208m%3d%% [Finished]\033[0m' "$percent"
fi
