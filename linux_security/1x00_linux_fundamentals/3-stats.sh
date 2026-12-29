#!/bin/bash
ls -l "$1" | awk '!/^total / {print $3}' | uniq -c | sort -r | head -n 1
