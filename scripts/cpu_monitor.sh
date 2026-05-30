#!/bin/bash

THRESHOLD=50
EMAIL="vaisakh.jayan@akumenbyq.com"
LOGFILE="$HOME/linux-server-load-monitoring/logs/cpu_alert.log"

mkdir -p "$HOME/linux-server-load-monitoring/logs"

CPU=$(mpstat 1 1 | awk '/Average/ && $2=="all" {print int(100 - $NF)}')

if [ -z "$CPU" ]; then
    CPU=0
fi

DATE=$(date)

if [ "$CPU" -ge "$THRESHOLD" ]; then

    echo "$DATE : CPU usage = ${CPU}% : ALERT MAIL SENT" >> "$LOGFILE"

    echo "Server Alert

CPU usage is high.

CPU Usage : ${CPU}%
Threshold : ${THRESHOLD}%
Time      : $DATE

Please check the system immediately." \
    | mail -s "CPU Alert - High CPU Usage" "$EMAIL"

else

    echo "$DATE : CPU usage = ${CPU}%" >> "$LOGFILE"

fi
