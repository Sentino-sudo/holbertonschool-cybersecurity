#!/bin/bash
if test -d "$1"; then
	newPath="$1/backups/"
	mkdir -p "$newPath"
	for file in "$1"/*.log; do
		if test "$(wc -c < "$file")" -gt 1024; then
			gzip "$file"
			mv "$file.gz" "$newPath"
		else
			echo "Skipping small file: $file"
		fi
	done
else
	exit 1
fi
