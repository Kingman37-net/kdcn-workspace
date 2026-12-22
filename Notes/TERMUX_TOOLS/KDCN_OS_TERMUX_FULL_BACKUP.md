═══════════════════════════════════════════════════════════
KDCN TERMUX RESTORE INSTRUCTIONS
═══════════════════════════════════════════════════════════

Backup Date: 2026-09-25 19:43
Backup Location (local): /storage/emulated/0/termux-full-backup-20260925-1943/
Backup Location (cloud): kdcn-os:termux-full-backup/termux-full-backup-20260925-1943/

═══════════════════════════════════════════════════════════
AFTER REINSTALLING TERMUX FROM F-DROID:
═══════════════════════════════════════════════════════════

1. Grant storage permission:
   termux-setup-storage

2. Navigate to backup:
   cd /storage/emulated/0/termux-full-backup-20260925-1943/

3. Restore configs FIRST (this sets up PATH):
   tar -xzf 01-configs.tar.gz -C $HOME

4. Restore projects:
   tar -xzf 02-kingman-site.tar.gz -C $HOME
   tar -xzf 03-KDCN37K.tar.gz -C $HOME
   tar -xzf 04-KDCN47K.tar.gz -C $HOME
   tar -xzf 05-KDCN.tar.gz -C $HOME
   tar -xzf 06-KDCN-RM.tar.gz -C $HOME
   tar -xzf 06-Mail.tar.gz -C $HOME

5. Reinstall packages:
   bash reinstall.sh

6. Set zsh as default shell:
   chsh -s zsh

7. Close Termux completely and reopen.

═══════════════════════════════════════════════════════════
IF ANYTHING FAILS — CLOUD RECOVERY:
═══════════════════════════════════════════════════════════

1. Install rclone:  pkg install rclone
2. Configure:       rclone config (add kdcn-os remote)
3. Download:        rclone copy kdcn-os:termux-full-backup/termux-full-backup-20260925-1943/ /storage/emulated/0/recovered-backup/ -P

═══════════════════════════════════════════════════════════
KDCN REPOS TO RECLONE (if tar fails):
═══════════════════════════════════════════════════════════

- git@github.com:Kingman37-net/KDCN.git
- git@github.com:Kingman37-net/kdcn-workspace.git         (KDCN37K)
- git@github.com:Kingman37-net/KDCN47K.git
- git@github.com:Kingman37-net/kdcn-platform.git
- git@github.com:Kingman37-net/kingman-digital-website.git (branch: Root)
- git@github.com:Kingman37-net/cto-website.git
- git@github.com:Kingman37-net/KDCN-store.git
- git@github.com:Kingman37-net/kdcn-internal-docs.git     (branch: master)
- git@github.com:Kingman37-net/kdcn-logo-kit.git
- github.com/Kingman37-net/kdcn-archive.git

═══════════════════════════════════════════════════════════