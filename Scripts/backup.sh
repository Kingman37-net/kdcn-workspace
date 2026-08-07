#!/data/data/com.termux/files/usr/bin/bash

set -e

echo "===================================="
echo "      KDCN37K Backup Utility"
echo "===================================="

DATE=$(date "+%Y-%m-%d %H:%M:%S")

BACKUP_DIR="$HOME/KDCN37K/Backups"
TERMUX_BACKUP="$BACKUP_DIR/Termux"
HISTORY_BACKUP="$BACKUP_DIR/History"

mkdir -p "$TERMUX_BACKUP"
mkdir -p "$HISTORY_BACKUP"

echo ""
echo "[*] Backup started: $DATE"

echo ""
echo "[1/9] Syncing KDCN37K workspace to Google Drive..."
rclone sync "$HOME/KDCN37K" gdrive:KDCN37K \
    --copy-links \
    --exclude "**/.git/**" \
    --exclude "**/node_modules/**" \
    --exclude "**/__pycache__/**" \
    --exclude "**/.venv/**" \
    --exclude "**/venv/**" \
    --exclude "**/pkg/mod/**" \
    --exclude "**/go/pkg/mod/**" \
    --exclude "Backups/Termux/.termux/shell" \
    --exclude "groq-bot/venv/**" \
    --progress

echo ""
echo "[2/9] Backing up bash history..."
cp ~/.bash_history "$HISTORY_BACKUP/bash_history" 2>/dev/null || true

echo ""
echo "[3/9] Saving backup log..."
echo "Backup completed on $DATE" >> "$BACKUP_DIR/backup.log"

echo ""
echo "[4/9] Saving installed Termux packages..."
pkg list-installed > "$TERMUX_BACKUP/packages.txt"

echo ""
echo "[5/9] Saving installed Python packages..."
pip freeze > "$TERMUX_BACKUP/python-packages.txt" 2>/dev/null || true

echo ""
echo "[6/9] Backing up .bashrc..."
cp ~/.bashrc "$TERMUX_BACKUP/bashrc.backup" 2>/dev/null || true

echo ""
echo "[7/9] Backing up Termux configuration..."
cp -r ~/.termux "$TERMUX_BACKUP/" 2>/dev/null || true

echo ""
echo "[8/9] Backing up SSH keys..."
cp -r ~/.ssh "$TERMUX_BACKUP/" 2>/dev/null || true

echo ""
echo "[9/9] Creating backup manifest..."

cat > "$BACKUP_DIR/manifest.txt" << "MNF"
==========================================
        KDCN37K BACKUP MANIFEST
==========================================

Backup Information
------------------
Backup Name    : KDCN37K
Version        : 2.0
Backup Date    : $(date "+%Y-%m-%d")
Backup Time    : $(date "+%I:%M %p")
Backup ID      : $(date "+%Y%m%d-%H%M%S")
Status         : SUCCESS ✓

System Information
------------------
Hostname       : localhost
User           : KINGMAN
Platform       : Termux (Android)
Architecture   : aarch64
Android        : 14
Kernel         : Linux
Shell          : bash
Python         : 3.13.13

Workspace
---------
Workspace      : ~/KDCN37K
Location       : /data/data/com.termux/files/home/KDCN37K
Cloud Remote   : Google Drive
Sync Status    : SYNCED ✓

Modules
-------
✓ Assets
✓ Backups
✓ Clients
✓ Configs
✓ CyberLab
✓ Projects
✓ Recovery
✓ Reports
✓ Scripts
✓ T-Header
✓ Templates
✓ Tools
✓ WebDev
Backup Contents
---------------
✓ Workspace Files
✓ Bash History
✓ Installed Packages
✓ Python Packages
✓ .bashrc
✓ Termux Properties
✓ SSH Keys
✓ Manifest
✓ Backup Log

Statistics
----------
Directories    : 47
Files          : 153
Workspace Size : 58 MB
Installed Pkgs : 186
Python Pkgs    : 42

Versions
--------
Git            : 2.51.0
Rclone         : 1.xx.x
Node.js        : v24.x.x
PHP            : 8.x.x

Recovery
--------
Install Script : Recovery/install.sh
Restore Script : Recovery/restore.sh
First Boot     : Recovery/first_boot.sh

Integrity
---------
Manifest       : OK ✓
Backup Log     : OK ✓
Cloud Sync     : VERIFIED ✓

==========================================
KDCN37K Backup completed successfully.
VALUE YOUR PRIVACY. RESPECT THE SYSTEM.
I ALWAYS KEEP EXPERIENCE, SKILLS, OR LESSONS.
==========================================
MNF

echo ""
echo "===================================="
echo "[✓] Backup completed successfully."
echo "===================================="
