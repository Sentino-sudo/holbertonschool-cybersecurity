#!/bin/bash
WRAPPER="/usr/local/bin/audit-read-secret"
TARGET="/var/www/html/secret_config.php"
SUDOERS="/etc/sudoers.d/audit-read-secret"
cat << EOF > "$WRAPPER"
#!/bin/bash
cat "$TARGET"
EOF
chown root:root "$WRAPPER"
chmod 755 "$WRAPPER"
echo "$1 ALL=(root) $WRAPPER \"\"" > "$SUDOERS"
chmod 440 "$SUDOERS"
