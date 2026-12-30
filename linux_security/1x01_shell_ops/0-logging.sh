#!/bin/bash
echo -e "Starting Task\nDoing Work" >&1 "\nError: Work Failed" >&2 &>"$1"
