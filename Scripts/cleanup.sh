#!/bin/bash
pkg autoclean

pkg clean

rm -rf ~/.cache/*


# ============================================
# KDCN37K Disk Cleanup Script
# Usage: ./cleanup.sh  or  dc
# ============================================

echo "============================================"
echo "       KDCN37K DISK CLEANUP TOOL"
echo "============================================"
echo ""

# Show current usage
echo "[*] Current disk usage:"
du -sh ~/KDCN37K
echo ""

# Confirm cleanup
read -p "⚠️  This will clean Go caches and compress Git. Continue? (y/n) " confirm
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
    echo "❌ Cleanup cancelled."
    exit 0
fi

echo ""
echo "[1/4] Cleaning Go module cache (Tools/GoWorkspace/pkg/)..."
rm -rf ~/KDCN37K/Tools/GoWorkspace/pkg/
echo "✅ Done."

echo ""
echo "[2/4] Cleaning global Go build cache..."
go clean -cache -modcache
echo "✅ Done."

echo ""
echo "[3/4] Compressing Git repository..."
cd ~/KDCN37K
git gc --aggressive --prune=now
echo "✅ Done."

echo ""
echo "[4/4] Removing duplicate/temporary files..."
# Remove duplicate installed_packages.txt if it exists
rm -f ~/KDCN37K/installed_packages.txt 2>/dev/null
rm -f ~/KDCN37K/installed_packages.txt 2>/dev/null
echo "✅ Done."

echo ""
echo "============================================"
echo "[*] Cleanup complete! New disk usage:"
du -sh ~/KDCN37K
echo "============================================"
