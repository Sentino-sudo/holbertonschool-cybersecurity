#!/bin/bash
exec >"$1" 2>&1; echo -e "Starting Task\nDoing Work"; echo "Error: Work Failed" >&2 
