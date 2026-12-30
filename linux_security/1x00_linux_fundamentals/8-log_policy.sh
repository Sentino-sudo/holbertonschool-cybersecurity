#!/bin/bash
LOGROTATE="/etc/logrotate.d/app"
chgrp "$2" "$1"
chmod g+s,o-rwx "$1"
cat << 'EOF' > "$LOGROTATE"
/var/log/app*.log {
	daily,
	rotate 7,
	missingok,
	notifempty,
	compress,
	create 0640 root www-data
}
EOF
chown root:root "$LOGROTATE"
chmod 640 "$LOGROTATE"
