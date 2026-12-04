#!/bin/bash
DEST="$HOME/backups"
mkdir -p "$DEST"
count=0
for d in "$@"; do
  if [ -d "$d" ]; then
    tar -czf "$DEST/$(basename "$d").tar.gz" "$d"
    count=$((count+1))
  fi
done
echo "$count folder(s) archived"
exit 0
