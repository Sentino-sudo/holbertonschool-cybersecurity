#!/bin/bash
sed -i -E 's/^#?PermitRootLogin.*/PermitRootLogin no/; s/^#?PasswordAuthentication.*/PasswordAuthentication no/; s/^#?PubkeyAuthentication.*/PubkeyAuthentication yes/' "$1"
if sshd -t; then
	systemctl reload ssh
