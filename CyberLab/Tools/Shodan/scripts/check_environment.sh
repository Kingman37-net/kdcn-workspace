#!/data/data/com.termux/files/usr/bin/bash

set -u

echo "======================================"
echo " KDCN Shodan Intelligence Lab"
echo " Environment Verification"
echo "======================================"

echo
echo "[1] Python version"
python --version

echo
echo "[2] Shodan CLI version"
shodan version

echo
echo "[3] Shodan command availability"
if command -v shodan >/dev/null 2>&1; then
    echo "Shodan CLI is available."
else
    echo "ERROR: Shodan CLI was not found."
    exit 1
fi

echo
echo "[4] Account information"
shodan info

echo
echo "======================================"
echo " Verification complete"
echo "======================================"
