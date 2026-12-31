#!/bin/bash
until nc -z "$1" 80; do
	echo "Waiting..."
	sleep 2
done
echo "Service UP!"
