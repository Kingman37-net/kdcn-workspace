#!/data/data/com.termux/files/usr/bin/bash

set -e

SOURCE="$HOME/KDCN37K"
DEST="$HOME/storage/shared/KDCN37K/kdcn_backups"

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p "$DEST"

tar -czf "$DEST/KDCN37K_$DATE.tar.gz" -C "$HOME" KDCN37K

echo ""
echo "===================================="
echo "✅ Local backup completed!"
echo "📦 Backup archive:"
echo "$DEST/KDCN37K_$DATE.tar.gz"
echo "===================================="
