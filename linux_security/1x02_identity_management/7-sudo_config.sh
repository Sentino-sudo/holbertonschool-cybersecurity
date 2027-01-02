#!/bin/bash
mkdir -p /etc/sudoers.d/junior
echo "$1 ALL=(root) /usr/bin/systemctl restart apache2, /usr/bin/journalctl" > /etc/sudoers.d/junior
visudo -c
