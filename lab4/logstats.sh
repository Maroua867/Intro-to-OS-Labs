#!/bin/bash
if [ $# -ne 1 ] || [ ! -f "$1" ]; then
  echo "Usage: $0 <logfile>" >&2
  exit 2
fi
TOTAL=$(wc -l < "$1")
TOPIP=$(awk '{print $2}' "$1" | sort | uniq -c | sort -nr | head -1 | awk '{print $2 " (" $1 ")"}')
ERRORS=$(awk '$3 >= 400' "$1" | wc -l)
echo "Requests: $TOTAL, Top IP: $TOPIP"
echo "Errors: $ERRORS (status 400 or more)"
