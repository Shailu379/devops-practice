#!/bin/bash

LOG_FILE="/home/don/services_monitor.log"
DATE=$(date)

for service in sshd nginx; do

    STATUS=$(/usr/bin/systemctl is-active $service)

    if [ "$STATUS" != "active" ]; then
        /usr/bin/systemctl start $service
        sleep 2
        NEW_STATUS=$(/usr/bin/systemctl is-active $service)

        if [ "$NEW_STATUS" == "active" ]; then
            echo "[$DATE] ALERT: $service restarted successfully." >> $LOG_FILE
        else
            echo "[$DATE] CRITICAL: $service failed to start!" >> $LOG_FILE
        fi

    else
        echo "[$DATE] OK: $service running fine." >> $LOG_FILE
    fi

done
