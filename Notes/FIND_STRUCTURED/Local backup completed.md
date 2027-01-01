Yes. Since your main project is in:

~/KDCN37K

and your backup destination is:

~/storage/shared/KDCN37K/kdcn_backups

you have several good options.

Option 1: Mirror backup (recommended)

This makes the backup an exact copy of your Termux folder.

mkdir -p ~/storage/shared/KDCN37K/kdcn_backups

rsync -av --delete \
~/KDCN37K/ \
~/storage/shared/KDCN37K/kdcn_backups/

-a = archive mode (preserves files and directories)

-v = verbose output

--delete = removes files from the backup that no longer exist in the source



---

Option 2: Simple copy

If you don't want old files deleted:

cp -r ~/KDCN37K/* \
~/storage/shared/KDCN37K/kdcn_backups/


---

Option 3: Timestamped backup (best for keeping history)

This creates a new backup folder each time.

DATE=$(date +"%Y-%m-%d_%H-%M-%S")

mkdir -p ~/storage/shared/KDCN37K/kdcn_backups/$DATE

cp -r ~/KDCN37K/* \
~/storage/shared/KDCN37K/kdcn_backups/$DATE/

Example:

kdcn_backups/
├── 2026-08-04_18-10-00/
├── 2026-08-05_08-30-15/
└── 2026-08-06_21-45-02/


---

Automate it with a script

Create a script:

nano ~/KDCN37K/Scripts/local_backup.sh

Paste:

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

Make it executable:

chmod +x ~/KDCN37K/Scripts/local_backup.sh

Run it:

~/KDCN37K/Scripts/local_backup.sh

Every time you run it, you'll get a new dated backup inside:

~/storage/shared/KDCN37K/kdcn_backups/

This approach works well because it preserves previous backups instead of overwriting them, making it easier to recover older versions if needed.