#!/bin/bash
# Daily AI summary workflow
DATE=$(date "+%Y-%m-%d")
LOG_FILE="$HOME/KDCN37K/AI/Logs/summary_$DATE.log"
echo "AI Daily Summary – $DATE" > "$LOG_FILE"
echo "Running health check..." >> "$LOG_FILE"
bash ~/KDCN37K/Scripts/health-monitor.sh >> "$LOG_FILE"
echo "Done." >> "$LOG_FILE"
