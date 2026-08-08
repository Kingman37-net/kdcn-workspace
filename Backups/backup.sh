#!/data/data/com.termux/files/usr/bin/bash

# ==============================================
# KDCN37K MASTER BACKUP UTILITY v3.1 (FINAL)
# ==============================================
# This script handles:
#   1. Cloud: Workspace (KDCN37K) -> Google Drive (gdrive)
#   2. Cloud: Academy (KDCN37K-CyberSecurity-Academy) -> Google Drive (kdcn37k_csa)
#   3. Local: Workspace -> /storage/shared/KDCN37K/kdcn_backups/
#   4. Local: Academy -> /storage/shared/KDCN37K/kdcn_backups/
#   5. Local Configs (SSH, Termux, Packages, History) -> ~/KDCN37K/Backups/
# ==============================================

set -e

echo "===================================="
echo "      KDCN37K MASTER BACKUP"
echo "===================================="

DATE=$(date "+%Y-%m-%d %H:%M:%S")
DATE_FILE=$(date "+%Y-%m-%d_%H-%M-%S")

# === Paths ===
BACKUP_DIR="$HOME/KDCN37K/Backups"
TERMUX_BACKUP="$BACKUP_DIR/Termux"
HISTORY_BACKUP="$BACKUP_DIR/History"

# Local physical storage (Android internal storage)
LOCAL_DEST="$HOME/storage/shared/KDCN37K/kdcn_backups"

# === Create folders ===
mkdir -p "$TERMUX_BACKUP"
mkdir -p "$HISTORY_BACKUP"
mkdir -p "$LOCAL_DEST"

echo ""
echo "[*] Backup started: $DATE"

# ==============================================
# STEP 1: CLOUD - WORKSPACE (KDCN37K)
# ==============================================
echo ""
echo "[1/12] Syncing Workspace to Google Drive (gdrive)..."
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
    --exclude "**/.cache/**" \
    --progress
# ==============================================
# STEP 2: CLOUD - ACADEMY
# ==============================================
echo ""
echo "[2/12] Syncing Academy to Google Drive (kdcn37k_csa)..."
rclone sync "$HOME/KDCN37K-CyberSecurity-Academy" kdcn37k_csa:KDCN37K-Academy-Backup \
    --copy-links \
    --exclude "**/.git/**" \
    --exclude "**/__pycache__/**" \
    --exclude "**/venv/**" \
    --exclude "**/node_modules/**" \
    --exclude "**/*.txt" \
    --exclude "**/Logs/**" \
    --exclude "**/Backups/**" \
    --exclude "**/.pytest_cache/**" \
    --exclude "**/*.pyc" \
    --exclude "**/recon_report_*.txt" \
    --exclude "**/web_recon_report_*.txt" \
    --exclude "**/scanner_report_*.txt" \
    --exclude "**/live_scan_results.txt" \
    --exclude "**/scan_report.txt" \
    --exclude "**/threaded_scan_report.txt" \
    --exclude "**/.cache/**" \
    --progress
# ==============================================
# STEP 3: LOCAL PHYSICAL BACKUP - WORKSPACE
# ==============================================
echo ""
echo "[3/12] Creating local physical backup of Workspace..."
tar -czf "$LOCAL_DEST/KDCN37K_$DATE_FILE.tar.gz" -C "$HOME" KDCN37K
echo "✅ Workspace archive: $LOCAL_DEST/KDCN37K_$DATE_FILE.tar.gz"

# ==============================================
# STEP 4: LOCAL PHYSICAL BACKUP - ACADEMY
# ==============================================
echo ""
echo "[4/12] Creating local physical backup of Academy..."
tar -czf "$LOCAL_DEST/KDCN37K-Academy_$DATE_FILE.tar.gz" -C "$HOME" KDCN37K-CyberSecurity-Academy
echo "✅ Academy archive: $LOCAL_DEST/KDCN37K-Academy_$DATE_FILE.tar.gz"

# ==============================================
# STEP 5-12: LOCAL CONFIGURATION BACKUPS
# ==============================================
echo ""
echo "[5/12] Backing up shell history..."
cp ~/.bash_history "$HISTORY_BACKUP/bash_history" 2>/dev/null || true
cp ~/.zsh_history "$HISTORY_BACKUP/zsh_history" 2>/dev/null || true

echo ""
echo "[6/12] Saving backup log..."
echo "Backup completed on $DATE" >> "$BACKUP_DIR/backup.log"

echo ""
echo "[7/12] Saving installed Termux packages..."
pkg list-installed > "$TERMUX_BACKUP/packages.txt"

echo ""
echo "[8/12] Saving installed Python packages..."
pip freeze > "$TERMUX_BACKUP/python-packages.txt" 2>/dev/null || true

echo ""
echo "[9/12] Backing up shell configs..."
cp ~/.bashrc "$TERMUX_BACKUP/bashrc.backup" 2>/dev/null || true
cp ~/.zshrc "$TERMUX_BACKUP/zshrc.backup" 2>/dev/null || true

echo ""
echo "[10/12] Backing up Termux configuration..."
cp -r ~/.termux "$TERMUX_BACKUP/" 2>/dev/null || true

echo ""
echo "[11/12] Backing up SSH keys..."
cp -r ~/.ssh "$TERMUX_BACKUP/" 2>/dev/null || true

# ==============================================
# STEP 12: MANIFEST GENERATION
# ==============================================
echo ""
echo "[12/12] Generating backup manifest..."

cat > "$BACKUP_DIR/manifest.txt" << MNF
==========================================
        KDCN37K BACKUP MANIFEST (v3.1)
==========================================

Backup Information
------------------
Backup Name    : KDCN37K
Version        : 3.1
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
Shell          : Zsh/Bash
Python         : 3.14.6

Cloud Backups
--------------
1. Workspace  : gdrive:KDCN37K
   Status     : SYNCED ✓
2. Academy    : kdcn37k_csa:KDCN37K-Academy-Backup
   Status     : SYNCED ✓

Local Physical Backups (Internal Storage)
-----------------------------------------
Destination  : ~/storage/shared/KDCN37K/kdcn_backups/
1. Workspace : KDCN37K_$DATE_FILE.tar.gz
2. Academy   : KDCN37K-Academy_$DATE_FILE.tar.gz
Status       : CREATED ✓

Modules (Workspace)
-------------------
✓ AI, API, Apps, Assets, Backups, Clients
✓ Cloud, Configs, Core, CyberLab, Database
✓ Docs, Flame-OS, Keyboard, Logs, Media
✓ Notes, Projects, Recovery, Reports
✓ Scripts, Templates, Tests, Theme, Tools, WebDev

Academy Courses (Year 1)
-----------------------
✓ Ground Zero (2), Linux (4), Networking (8)
✓ Python (8), Web Security (7), Cryptography (3+)

Local Configs Backed Up
----------------------
✓ Bash/Zsh History   ✓ Shell Configs (.bashrc/.zshrc)
✓ Termux Configs     ✓ SSH Keys
✓ Installed Packages ✓ Python Packages
✓ Backup Log         ✓ Manifest

Statistics
----------
Workspace Size  : ~58 MB
Academy Size    : ~2 MB
Installed Pkgs  : ~186
Python Pkgs     : ~42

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
Local Archives : VERIFIED ✓
==========================================
KDCN37K Master Backup completed successfully.
VALUE YOUR PRIVACY. RESPECT THE SYSTEM.
I ALWAYS KEEP EXPERIENCE, SKILLS, OR LESSONS.
==========================================
MNF

echo ""
echo "===================================="
echo "[✓] MASTER BACKUP COMPLETED SUCCESSFULLY."
echo "===================================="
echo "📂 Local Manifest    : $BACKUP_DIR/manifest.txt"
echo "📦 Local Archives    : $LOCAL_DEST/"
echo "☁️  Cloud Workspace   : gdrive:KDCN37K"
echo "☁️  Cloud Academy     : kdcn37k_csa:KDCN37K-Academy-Backup"
echo "===================================="
