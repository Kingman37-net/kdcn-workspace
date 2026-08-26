#!/data/data/com.termux/files/usr/bin/bash

clear

echo "========================================"
echo "      KDCN37K SYSTEM HEALTH MONITOR"
echo "========================================"
echo

echo "[SYSTEM]"
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Hostname: $(hostname)"
echo

echo "[STORAGE]"
echo "--- Termux Private Storage ---"
df -h $HOME
echo "--- Android Internal Storage ---"
df -h /data 2>/dev/null || echo "Data partition info unavailable"
echo

echo "[MEMORY]"
free -h
echo

echo "[CPU LOAD]"
uptime
echo

echo "[BATTERY STATUS]"
BATTERY=$(termux-battery-status 2>/dev/null | grep percentage | cut -d':' -f2 | tr -d ', }')
if [ ! -z "$BATTERY" ]; then
    echo "Battery Level: ${BATTERY}%"
    STATUS=$(termux-battery-status 2>/dev/null | grep status | cut -d':' -f2 | tr -d ', }' | sed 's/"//g')
    echo "Charging Status: $STATUS"
else
    echo "Battery info unavailable (Is Termux:API installed?)"
fi
echo

echo "[NETWORK]"
if ping -c 1 google.com >/dev/null 2>&1; then
    echo "Internet: Connected"
    IP=$(termux-wifi-connectioninfo 2>/dev/null | grep ip | cut -d':' -f2 | tr -d ', }' | sed 's/"//g')
    if [ ! -z "$IP" ]; then
        echo "Local IP: $IP"
    fi
else
    echo "Internet: Offline"
fi
echo

# Get IP address using multiple methods
IP=$(ip addr show wlan0 2>/dev/null | grep -oP '(?<=inet\s)\d+\.\d+\.\d+\.\d+' | head -1)
if [ -z "$IP" ]; then
    IP=$(ip addr show 2>/dev/null | grep -oP '(?<=inet\s)\d+\.\d+\.\d+\.\d+' | grep -v '127.0.0.1' | head -1)
fi
if [ -z "$IP" ]; then
    IP="Not connected"

fi
echo "[GIT STATUS]"
if [ -d "$HOME/KDCN37K/.git" ]; then
    cd $HOME/KDCN37K
    git status --short
else
    echo "KDCN37K Git repository not found."
fi

echo
echo "========================================"
echo "System check complete."
echo "========================================"
