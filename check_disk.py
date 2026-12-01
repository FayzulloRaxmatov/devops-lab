#!/usr/bin/env python3
import shutil
import datetime

THRESHOLD = 20
LOGFILE = "/var/log/disk_check.log"

total, used, free = shutil.disk_usage("/")
free_percent = free / total * 100

if free_percent < THRESHOLD:
    timestamp = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    with open(LOGFILE, "a") as f:
        f.write(f"[{timestamp}] OGOHLANTIRISH: bo'sh joy {free_percent:.1f}% (chegaradan past, {THRESHOLD}%)\n")

