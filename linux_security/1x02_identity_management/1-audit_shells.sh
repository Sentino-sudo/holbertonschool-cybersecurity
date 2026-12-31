#!/bin/bash
awk -F: '$1 < 1000 && $7 ~ /sh$/ {print $1}' "$1"
