#!/data/data/com.termux/files/usr/bin/bash

clear

echo "══════════════════════════════════════"
echo "      🧹 KDCN37K CLEANUP UTILITY"
echo "══════════════════════════════════════"
echo ""

echo "[1/5] Cleaning Termux package cache..."
pkg autoclean -y >/dev/null 2>&1
apt clean >/dev/null 2>&1

echo "[2/5] Removing Python cache..."
find ~/KDCN37K -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null
find ~/KDCN37K -type f -name "*.pyc" -delete 2>/dev/null

echo "[3/5] Removing temporary files..."
find ~/KDCN37K -type f \( -name "*.tmp" -o -name "*.temp" -o -name "*~" \) -delete 2>/dev/null

echo "[4/5] Cleaning pip cache..."
rm -rf ~/.cache/pip 2>/dev/null

echo "[5/5] Cleaning thumbnail/cache folders..."
rm -rf ~/.cache/* 2>/dev/null

echo ""
echo "══════════════════════════════════════"
echo "✅ Cleanup completed successfully."
echo "══════════════════════════════════════"

echo ""
read -p "Press Enter to continue..."
