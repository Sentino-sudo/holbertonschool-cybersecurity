#!/bin/bash
find "$1" -name "*.log" -print0 2>/dev/null | xargs -0 -I {} mv -- "{}" "{}.old"
