#!/bin/bash
ls -l "$1" | awk '!/^total / {print $3}' | uniq -c | sort -rn | head -n 1
