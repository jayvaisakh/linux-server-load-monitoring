# Linux Server Load Monitoring and Email Alert Automation

## Project Overview

This project demonstrates Linux server CPU monitoring and automated email alerting using Bash scripting, Exim4 SMTP relay, and cron automation.

The monitoring script continuously checks CPU usage and automatically sends email notifications whenever CPU usage exceeds the defined threshold.

The project includes:

* CPU monitoring using mpstat
* automated email alerting
* Exim4 SMTP relay configuration
* Gmail SMTP integration
* stress testing
* cron-based automation
* log management

---

# Technologies Used

* Ubuntu Linux
* Bash Scripting
* Exim4
* Gmail SMTP Smarthost
* Cron
* mpstat
* stress
* mailutils

---

# Project Structure

```text id="l8bm0s"
linux-server-load-monitoring/
├── README.md
├── docs/
│   └── exim4-smarthost-configuration.md
├── logs/
│   └── cpu_alert.log
├── screenshots/
└── scripts/
    └── cpu_monitor.sh
```

---

# Install Required Packages

```bash id="2j6e08"
sudo apt update

sudo apt install sysstat stress exim4 mailutils tree -y
```

---

# CPU Monitoring Script

Location:

```text id="2vvft6"
scripts/cpu_monitor.sh
```

### Script Features

* monitors CPU usage using mpstat
* compares CPU usage against threshold
* generates monitoring logs
* sends automated email alerts
* supports cron automation

---

# CPU Monitoring Script

```bash id="jdn0x6"
#!/bin/bash

THRESHOLD=50
EMAIL="your-email@example.com"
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
```

---

# Generate CPU Load for Testing

```bash id="z9bg5w"
stress --cpu 4 --timeout 40
```

---

# Real-Time CPU Monitoring

```bash id="3kto6z"
mpstat 1
```

---

# Running the Monitoring Script

```bash id="ltckpc"
cd ~/linux-server-load-monitoring

./scripts/cpu_monitor.sh
```

---

# Continuous Monitoring Loop

```bash id="vz4o7h"
while true
do
    ./scripts/cpu_monitor.sh
    sleep 10
done
```

---

# Sample CPU Alert Log

```bash id="r8r69v"
tail -n 10 logs/cpu_alert.log
```

Example output:

```text id="e6edpt"
Fri May 30 01:20:10 AM IST 2026 : CPU usage = 8%
Fri May 30 01:20:20 AM IST 2026 : CPU usage = 52% : ALERT MAIL SENT
Fri May 30 01:20:30 AM IST 2026 : CPU usage = 48%
```

---

# Cron Automation

Edit crontab:

```bash id="a4wo80"
crontab -e
```

Example cron entry:

```bash id="w2wgnm"
* * * * * /home/vboxuser/linux-server-load-monitoring/scripts/cpu_monitor.sh
```

This executes the monitoring script automatically every minute.

---

# Exim4 SMTP Mail Validation

```bash id="8w2nlh"
sudo grep -a -E "smtp.gmail.com|250 2.0.0 OK|Completed" /var/log/exim4/mainlog | tail -n 2
```

Example output:

```text id="ehv79o"
2026-05-30 11:10:05 1wTCQU-00018e-Dn => your-email@example.com R=smarthost T=remote_smtp_smarthost H=smtp.gmail.com [192.178.xxx.xxx] X=TLS1.3 CV=yes DN="CN=smtp.gmail.com" A=plain C="250 2.0.0 OK"

2026-05-30 11:10:05 1wTCQU-00018e-Dn Completed

Exim4 SMTP relay and mail delivery completed successfully.
```

---

# Additional Documentation

Detailed Exim4 smarthost and Gmail SMTP relay configuration documentation is available in:

```text id="szgl2t"
docs/exim4-smarthost-configuration.md
```

---

# Screenshots Included

* project folder structure
* CPU monitoring script
* stress testing
* real-time CPU monitoring
* monitoring loop
* CPU alert logs
* Exim4 SMTP validation
* email alert inbox
* cron automation

---

# Key Learnings

This project provided hands-on experience with:

* Linux monitoring
* Bash scripting
* cron automation
* Exim4 mail server
* SMTP relay configuration
* Gmail smarthost integration
* logging and alerting
* CPU performance monitoring

---

# Conclusion

This project successfully demonstrates Linux server CPU monitoring and automated email alerting using Bash scripting, Exim4 SMTP relay, and cron automation.

The system is capable of:

* monitoring server CPU usage
* generating monitoring logs
* sending automated email alerts
* running continuously through cron scheduling

---

# Author

Vaisakh J

