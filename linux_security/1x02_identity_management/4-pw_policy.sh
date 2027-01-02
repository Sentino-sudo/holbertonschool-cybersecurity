#!/bin/bash
apt-get install -y "$1"
sed -i '/pam_pwnquality.so/s/.*/password requisite pam_pwnquality.so minlen=12 minclass=3/' "$2"
