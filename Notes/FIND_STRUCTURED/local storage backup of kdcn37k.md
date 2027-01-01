Yes. Since you're creating a compressed .tar.gz backup, I recommend replacing your current script with this version.

# !/data/data/com.termux/files/usr/bin/bash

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

Why this is better

✅ No unnecessary empty folders.

✅ No tar: Removing leading '/'... message.

✅ Every backup is saved as a single compressed archive.

✅ Easy to copy to Google Drive or another storage location later.


Your backup folder will look like this:

~/storage/shared/KDCN37K/kdcn_backups/
├── KDCN37K_2026-08-04_18-35-10.tar.gz
├── KDCN37K_2026-08-05_09-12-44.tar.gz
├── KDCN37K_2026-08-06_21-00-17.tar.gz

To restore one of these backups later, you can use:

tar -xzf ~/storage/shared/KDCN37K/kdcn_backups/KDCN37K_2026-08-04_18-35-10.tar.gz -C ~

That will recreate the ~/KDCN37K folder with all its contents.