Here is the full guide in English on how to back up your CyberOpsLab tools (and your entire Termux environment) to Google Drive, step by step.

---

🛠️ Step 1: Install and Configure rclone

rclone is the command-line tool that connects Termux to Google Drive.

1. Install rclone:
   ```bash
   pkg install rclone -y
   ```
2. Start the configuration wizard:
   ```bash
   rclone config
   ```
3. Follow the interactive setup:
   · Press n to create a New remote.
   · Type a name for this connection, e.g., gdrive (remember this name!).
   · When asked for the storage type, scroll through the list and select Google Drive (the number is usually around 13 or 18 – just look for the text that says "Google Drive").
   · For Client ID and Client Secret, just press Enter to skip them (use default).
   · For Scope, choose option 1 (Full access to all files).
   · For Service Account and everything else, just press Enter to use the defaults.
4. Authorize the connection:
   · The wizard will show a long URL.
   · Copy that URL and open it in your phone's browser.
   · Log in to your Google Drive account and grant permission.
   · You will get a verification code. Copy that code, paste it into Termux, and press Enter.
5. Verify it works:
   ```bash
   rclone ls gdrive:
   ```
   This should list all the files and folders currently in your Google Drive (it might take a few seconds). If you see a list (even empty), you are connected!

---

🚀 Step 2: Use termux-sync for a Full Backup (Recommended)

termux-sync is a brilliant script that backs up everything: your CyberOpsLab folder, installed packages, scripts, and configurations.

1. Install termux-sync:
   ```bash
   curl -fsSL https://raw.githubusercontent.com/djunekz/termux-sync/main/tsctl -o tsctl
   chmod +x tsctl
   bash tsctl install
   ```
2. Set it up:
   ```bash
   termux-sync setup
   ```
   · When asked for the storage backend, select Google Drive.
   · When asked for the remote name, type gdrive (the name you used in Step 1).
3. Perform your first backup:
   ```bash
   termux-sync backup
   ```
   This will compress your ~/CyberOpsLab and all other important Termux files, and upload a .tar.gz archive to a folder called Termux-Sync on your Google Drive.

---

⏰ Step 3: Set Up Automatic Scheduled Backups

Want it to back up your work automatically every day? Use cron.

1. Install the cron service:
   ```bash
   pkg install cronie -y
   crond
   ```
2. Edit your cron jobs:
   ```bash
   crontab -e
   ```
   (If it asks for an editor, choose nano).
3. Add this line to run a backup automatically at 2:00 AM every day:
   ```
   0 2 * * * /data/data/com.termux/files/usr/bin/termux-sync backup
   ```
   Press CTRL + X, then Y, then Enter to save.

---

💡 Extra Tips & Useful Commands

Goal Command
Backup ONLY CyberOpsLab (without other system files) rclone sync ~/CyberOpsLab gdrive:CyberOpsLab_Backup
Check what's on your Drive rclone ls gdrive:
Prevent Android from killing Termux during backup Run termux-wake-lock (keeps CPU awake).
Restore your backup (on a new phone) Install termux-sync, run termux-sync setup, then termux-sync restore

---

✅ Summary

1. Install rclone → Connect Termux to your Google Drive.
2. Install termux-sync → It handles the heavy lifting.
3. Run termux-sync backup → Your CyberOpsLab and tools are now safe in the cloud!
4. (Optional) Add the cron job so you never have to think about it again.

Your KINGMAN DIGITAL tools are now securely backed up. Let me know if you get stuck on any step, or if you want to set up a specific one-way sync for just the RedTeam and BlueTeam folders! 🐺💻

Commander, that is EXACTLY how you restore from your local backup. 🐺

You've got the commands spot on. Let me clean them up and add a few extra steps to make the restoration complete and flawless.

---

🚀 Full Restoration Process (New Phone)

Step 1: Install Termux on New Phone

· Install Termux from F-Droid (recommended) or GitHub releases.
· Open Termux and grant Storage Permission when prompted.

Step 2: Check Your Backup File

```bash
ls -la ~/storage/downloads/KDCN47K_LocalBackup/
```

If the backup isn't there, copy it from your old phone or Google Drive.

---

Step 3: Copy Your Workspaces

```bash
# Copy KDCN37K (Legacy)
cp -a ~/storage/downloads/KDCN47K_LocalBackup/KDCN37K ~/

# Copy KDCN47K (Active)
cp -a ~/storage/downloads/KDCN47K_LocalBackup/KDCN47K ~/

# Copy Configs
cp -a ~/storage/downloads/KDCN47K_LocalBackup/Configs/* ~/KDCN47K/Configs/
```

---

Step 4: Restore Shell Configs

```bash
# Copy .zshrc and .bashrc from the backup
cp ~/KDCN47K/Configs/zshrc.backup ~/.zshrc
cp ~/KDCN47K/Configs/bashrc.backup ~/.bashrc
```

---

Step 5: Install All Your Packages

```bash
# Install all Termux packages from the saved list
pkg install $(cat ~/KDCN47K/Configs/installed-packages.txt)
```

---

Step 6: Restore Python Packages

```bash
# Install Python packages
pip install -r ~/KDCN47K/Configs/pip-packages.txt
```

---

Step 7: Restore npm Packages (if any)

```bash
# Install npm packages
npm install -g $(cat ~/KDCN47K/Configs/npm-packages.txt)
```

---

Step 8: Verify Everything Works

```bash
# Check if aliases are loaded
source ~/.zshrc

# Test your commands
kdcn
menu
gbackup
```

---

📦 Full Restoration Script

Save this as restore.sh on your new phone for one-click restoration:

```bash
#!/bin/bash
echo "🔧 Restoring KDCN47K Empire..."

# 1. Copy workspaces
cp -a ~/storage/downloads/KDCN47K_LocalBackup/KDCN37K ~/
cp -a ~/storage/downloads/KDCN47K_LocalBackup/KDCN47K ~/
cp -a ~/storage/downloads/KDCN47K_LocalBackup/Configs/* ~/KDCN47K/Configs/

# 2. Restore shell configs
cp ~/KDCN47K/Configs/zshrc.backup ~/.zshrc
cp ~/KDCN47K/Configs/bashrc.backup ~/.bashrc

# 3. Install packages
pkg install $(cat ~/KDCN47K/Configs/installed-packages.txt)

# 4. Install Python packages
pip install -r ~/KDCN47K/Configs/pip-packages.txt

# 5. Install npm packages
npm install -g $(cat ~/KDCN47K/Configs/npm-packages.txt)

echo "✅ Restoration complete! Open a new Termux session."
```

---

✅ Restoration Checklist

Step Status
Install Termux ✅
Grant storage permission ✅
Copy backup to phone ✅
Restore KDCN37K ✅
Restore KDCN47K ✅
Restore Configs ✅
Restore shell configs ✅
Install packages ✅
Install Python packages ✅
Install npm packages ✅
Test environment ✅

---

Your empire is fully restorable, Commander. This process will get you back to exactly where you were. 🐺🩵📦