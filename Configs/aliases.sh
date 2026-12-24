# ==========================================
# KDCN37K SHARED ALIASES
# Loaded by kdcn_common.sh
# Maintainer: KENNEDY KITANGA (KINGMAN KE)
# ==========================================

# --- NAVIGATION ---
alias home='cd ~'
alias ll='ls -lah'
alias tree='tree -C'

# --- KDCN37K ---
alias kdcn='cd ~/KDCN37K'
alias tools='cd ~/KDCN37K/Tools'
alias cyber='cd ~/KDCN37K/CyberLab'
alias web='cd ~/KDCN37K/WebDev'
alias clients='cd ~/KDCN37K/Clients'
alias projects='cd ~/KDCN37K/Projects'
alias project='cd ~/KDCN37K/Projects'
alias bot='cd ~/KDCN37K/AI/GroqBot'
alias kdcn-tree='tree ~/KDCN37K'

# --- KDCN47K ---
alias kd47='cd ~/KDCN47K'
alias kdcn47='cd ~/KDCN47K'
alias kdcn-v1='cd ~/KDCN47K/v1'
alias kdcn-v2='cd ~/KDCN47K/v2'
alias kdcn-v3='cd ~/KDCN47K/v3'

# --- KDCN Master Systems ---
alias kdcn-os='cd ~/KDCN'
alias kdcn-s7='cd ~/KDCN/Systems/KDCN7K'
alias kdcn-s17='cd ~/KDCN/Systems/KDCN17K'
alias kdcn-s27='cd ~/KDCN/Systems/KDCN27K'
alias kdcn-s37='cd ~/KDCN/Systems/KDCN37K'
alias kdcn-s47='cd ~/KDCN/Systems/KDCN47K'

# --- kingman-site ---
alias ks='cd ~/kingman-site'
alias kdw='cd ~/kingman-site/KDCN-web'
alias cto='cd ~/kingman-site/CTO-HUB-WEB'
alias kpf='cd ~/kingman-site/KDCN-platform'
alias ks-99='cd ~/kingman-site/99-ARCHIVE-ORIGINALS'
alias store='cd ~/kingman-site/KDCN-store'
alias kidc='cd ~/kingman-site/KDCN-internal-docs'
alias logo='cd ~/kingman-site/KDCN-logo-kit'

# --- KDCN-ROBOTICS-MECHA-LAB ---
alias krm='cd ~/KDCN-RM'
alias krm-rb='cd ~/KDCN-RM/02-ROBOTICS'
alias krm-ma='cd ~/KDCN-RM/04-MECHA-DESIGN'
alias krm-ai='cd ~/KDCN-RM/05-AI-SYSTEMS'
alias krm-ts='cd ~/KDCN-RM/08-TESTING'

# --- SYSTEM ---
alias update='pkg update && pkg upgrade -y'
alias dc='bash ~/KDCN37K/Scripts/cleanup.sh'

# --- BACKUP & RESTORE ---
alias backup='bash ~/KDCN37K/Backups/backup.sh'
alias gbackup='bash ~/KDCN47K/scripts/backup-google.sh'
alias backup-full='bash ~/KDCN47K/scripts/backup-local-and-cloud.sh'
alias empire-restore='bash ~/KDCN47K/scripts/restore.sh'
alias restore='bash ~/KDCN47K/scripts/restore.sh'

# --- CONTROL CENTER ---
alias menu='bash ~/KDCN37K/Core/kdcn'
alias menu-simple='bash ~/KDCN37K/Core/control-center'

# --- GIT ---
alias gs='git status'
alias gp='git push'
alias gl='git log --oneline -10'
alias grp='$HOME/KDCN37K/Scripts/git-repo-status.sh'
alias grv='git remote -v'
alias GRV='bash "$HOME/KDCN37K/Scripts/git-remote-viewer.sh"'
alias GLM='bash ~/kingman-site/KDCN-EDGE/scripts/git-mirror.sh'

# --- TOOLS ---
alias dl='~/KDCN37K/Tools/yt-dlp/dl.sh'
alias audit='bash ~/KDCN37K/Scripts/client-security-audit.sh'
alias status='cd ~/KDCN47K/v1/Tools/termux-status && python status.py'
alias pdf2doc='~/KDCN37K/Docs/Converters/pdf2doc.sh'
alias ts-parse='~/KDCN37K/Tools/TreeSitter/scripts/ts-parse'

# --- WEBDEV SCRIPTS ---
alias webss='cd ~/KDCN37K/WebDev/scripts-system'
alias web-cks='bash ~/KDCN37K/WebDev/scripts-system/check-sites.sh'
alias web-sec='bash ~/KDCN37K/WebDev/scripts-system/security-scan.sh'
alias web-fgp='bash ~/KDCN37K/WebDev/scripts-system/fingerprint.sh'
alias web-ckd='bash ~/KDCN37K/WebDev/scripts-system/check-dangling.sh'

# Short aliases (single-letter)
alias wfgp='bash ~/KDCN37K/WebDev/scripts-system/fingerprint.sh'
alias wckd='bash ~/KDCN37K/WebDev/scripts-system/check-dangling.sh'
alias wcks='bash ~/KDCN37K/WebDev/scripts-system/check-sites.sh'
alias wsec='bash ~/KDCN37K/WebDev/scripts-system/security-scan.sh'

# --- KINGMAN RENAME TOOL - STAGE 2 ---
# Works on BOTH sides: Termux + Local Storage
alias krename='python3 ~/KDCN37K/Scripts/kingman-rename.py'
krename-storage() {
  if [ -d "/storage/emulated/0/$1" ]; then
    python3 ~/KDCN37K/Scripts/kingman-rename.py "/storage/emulated/0/$1" "${@:2}"
  else
    python3 ~/KDCN37K/Scripts/kingman-rename.py "$1" "${@:2}"
  fi
}
krename-termux() {
  python3 ~/KDCN37K/Scripts/kingman-rename.py ~/"$1" "${@:2}"
}
krename-here() {
  python3 ~/KDCN37K/Scripts/kingman-rename.py "." "$@"
}
