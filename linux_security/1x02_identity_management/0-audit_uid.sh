#!/bin/bash
awk -F : '$2 == 0 && $1 != "root" {print $1}'
