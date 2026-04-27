#!/bin/bash

LOG_FILE="/home/don/nginx_monitor.log"
DATE=$(date)
STATUS=$(/usr/bin/systemctl is-active nginx)

LAST_STATUS=$(tail -1 $LOG_FILE 2>/dev/null)

if [ "$STATUS" != "active" ]; then
    /usr/bin/systemctl start nginx
    sleep 2
    NEW_STATUS=$(/usr/bin/systemctl is-active nginx)

    if [ "$NEW_STATUS" == "active" ]; then
        echo "[$DATE] ALERT: nginx restarted successfully." >> $LOG_FILE
    else
        echo "[$DATE] CRITICAL: nginx failed to start!" >> $LOG_FILE
    fi
else
    # Only log if last line was not OK
    echo "$LAST_STATUS" | grep -q "OK" || echo "[$DATE] OK: sshd running fine." >> $LOG_FILE
fi
