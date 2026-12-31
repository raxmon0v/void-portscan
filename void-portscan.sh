#!/usr/bin/env bash

read -rp "Ip address: " ip
read -rp "Starting port: " start
read -rp "Ending port: " end

if (( start >= end )); then
	printf "\n\r\033[33mThe ending port must be greater than the starting port.\033[0m\n"
	exit 1
fi

total=$(( end - start + 1 ))
open_ports=0

printf "\nStarting VOID portscan at $(date)\n"
printf "This tool is designed to search for open TCP ports.\n"

printf "\nTarget: %s\n" "$ip"
printf "\n"

for (( port=$start; port<=$end; port++ )); do
	if ( : > /dev/tcp/$ip/$port ) 2>/dev/null; then
		printf "\r\033[2K  %5d - Open\n" "$port"
		open_ports+=1
	fi
	percent=$(( port * 100 / total ))
	printf "\r\033[2K\033[33m%3d%% [Scanning ports...]\033[0m" "$percent"
done

if (( open_ports == 0 )); then
	printf "\r\033[2K\033[33m\n%3d%% [Finished - No open ports found]\033[0m" "$percent"
else
	printf "\r\033[2K\033[33m\n%3d%% [Finished]\033[0m" "$percent"
fi
