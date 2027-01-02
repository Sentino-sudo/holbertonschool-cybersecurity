#!/bin/bash
useradd -m "$1"
passwd -l "$1"
mkdir -p ~/.ssh/ && chmod 700 ~/.ssh/
echo "$2" > ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys
chown -R "$1" ~/.ssh
