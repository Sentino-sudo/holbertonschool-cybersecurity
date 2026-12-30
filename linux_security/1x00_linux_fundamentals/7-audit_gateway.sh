#!/bin/bash
WRAPPER="/usr/local/bin/audit-read-secret"
SUDOERS="/etc/sudoers.d/audit-read-secret"
if [[ ! "$1" =~ ^[a-z_][a-z0-9_-]*[$]?$ ]] || id "$1" >/dev/null 2>&1; then
	exit 1
fi
cat << 'EOF' > "$WRAPPER"
#!/bin/bash
shift "$#"
cat /var/www/html/secret_config.php
EOF
chown root:root "$WRAPPER"
chmod 755 "$WRAPPER"
echo "$1 ALL=(root) NOPASSWD: $WRAPPER \"\"" > "$SUDOERS"
chmod 440 "$SUDOERS"
