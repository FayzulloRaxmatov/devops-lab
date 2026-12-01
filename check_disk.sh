#!/bin/bash
THRESHOLD=20
LOGFILE="/var/log/disk_check.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

AVAIL=$(df --output=pcent / | tail -1 | tr -dc '0-9')
FREE=$((100 - AVAIL))

if [ "$FREE" -lt "$THRESHOLD" ]; then
    echo "[$TIMESTAMP] OGOHLANTIRISH: bo'sh joy ${FREE}% (chegaradan past, ${THRESHOLD}%)" >> "$LOGFILE"
fi
