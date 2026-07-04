#!/data/data/com.termux/files/usr/bin/bash

echo "Backup started: $(date)"

rclone sync ~/KDCN37K gdrive:KDCN37K

echo "Backup completed: $(date)"
