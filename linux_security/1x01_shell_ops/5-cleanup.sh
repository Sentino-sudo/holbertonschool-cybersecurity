#!/bin/bash
for username in $(cat "$1"); do
	if id "$username" &>/dev/null; then
		usermod -L "$username"
		echo "User "$username" locked"
	else
		echo "User "$username" not found"
	fi
done	
