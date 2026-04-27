#!/bin/bash

LOG_FILE="/home/don/sshd_monitor.log"
DATE=$(date)
STATUS=$(/usr/bin/systemctl is-active sshd)

LAST_STATUS=$(tail -1 $LOG_FILE 2>/dev/null)

if [ "$STATUS" != "active" ]; then
    /usr/bin/systemctl start sshd
    sleep 2
    NEW_STATUS=$(/usr/bin/systemctl is-active sshd)

    if [ "$NEW_STATUS" == "active" ]; then
        echo "[$DATE] ALERT: sshd restarted successfully." >> $LOG_FILE
    else
        echo "[$DATE] CRITICAL: sshd failed to start!" >> $LOG_FILE
    fi
else
    # Only log if last line was not OK
    echo "$LAST_STATUS" | grep -q "OK" || echo "[$DATE] OK: sshd running fine." >> $LOG_FILE
fi
