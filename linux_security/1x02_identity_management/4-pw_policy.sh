#!/bin/bash
apt-get install -y $1
sed -i '/pam_pwquality.so/s/.*/password requisite pam_pwnquality.so minlen=12 minclass=3/' "$2"
