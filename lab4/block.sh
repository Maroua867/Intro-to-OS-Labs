#!/bin/bash
if [ $# -ne 1 ]; then
  echo "Usage: $0 <IP>" >&2
  exit 2
fi
IP="$1"
if grep -q "^$IP " suspects.txt; then
  echo "$IP is a BLOCK"
  exit 0
else
  echo "$IP is not a suspect"
  exit 1
fi
