#!/bin/bash

EMAIL="vaisakh.jayan@akumenbyq.com"
LOGFILE="$HOME/linux-server-load-monitoring/logs/cpu_alert.log"
CPU=$(mpstat 1 1 | awk '/Average/ {print int(100 - $NF)}')

echo "$(date) : CPU usage = $CPU%" >> "$LOGFILE"

if [ "$CPU" -ge 80 ]; then
    echo "CPU usage is high: $CPU%" | mail -s "CPU Alert" "$EMAIL"
fi
