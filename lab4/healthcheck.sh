#!/bin/bash
if [ $# -ne 1 ] || [ "$1" != "run" ]; then
  echo "Usage: $0 run" >&2
  exit 2
fi
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Disk / : $(df -h / | awk 'NR==2 {print $5}')"
echo "Memory: $(free -m | awk 'NR==2 {print $3 " used / " $2 " MB"}')"
echo "Processes: $(ps -e | wc -l)"
echo "Top CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4
if systemctl is-active --quiet cron; then
  echo "cron: active"
else
  echo "cron: inactive"
fi
USE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
if [ "$USE" -ge 90 ]; then
  echo "WARNING: disk 90% full or more" >&2
  exit 1
fi
exit 0
