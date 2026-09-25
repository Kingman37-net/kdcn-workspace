# ==========================================
# KDCN37K SHARED CONFIG
# Loaded by .bashrc and .zshrc
# ==========================================

# --- ENVIRONMENT ---
export BOT_BASE="$HOME/KDCN37K/AI/groq-bot"
export GOPATH="$HOME/KDCN37K/Tools/GoWorkspace"
[ -d "$GOPATH/bin" ] && export PATH="$PATH:$GOPATH/bin"

# --- ALIASES ---
alias kdcn='cd ~/KDCN37K'
alias home='cd ~'
alias tools='cd ~/KDCN37K/Tools'
alias cyber='cd ~/KDCN37K/CyberLab'
alias web='cd ~/KDCN37K/WebDev'
alias clients='cd ~/KDCN37K/Clients'
alias projects='cd ~/KDCN37K/Projects'
alias kd47='cd ~/KDCN47K'
alias kdcn47='cd ~/KDCN47K'
alias kdcn-v1='cd ~/KDCN47K/v1'
alias kdcn-v2='cd ~/KDCN47K/v2'
alias kdcn-v3='cd ~/KDCN47K/v3'
alias bot='cd ~/KDCN37K/AI/GroqBot'
alias ll='ls -lah'
alias tree='tree -C'
alias update='pkg update && pkg upgrade -y'
alias gs='git status'
alias gp='git push'
alias gl='git pull'
alias backup='bash ~/KDCN37K/Backups/backup.sh'
alias dc='bash ~/KDCN37K/Scripts/cleanup.sh'
alias kdcn-tree='tree ~/KDCN37K'
alias menu='bash ~/KDCN37K/Core/kdcn'
alias menu-simple='bash ~/KDCN37K/Core/control-center'
alias dl="~/KDCN37K/Tools/yt-dlp/dl.sh"
alias audit='bash ~/KDCN37K/Scripts/client-security-audit.sh'
alias status='cd ~/KDCN47K/v1/Tools/termux-status && python status.py'
alias pdf2doc="~/KDCN37K/Docs/Converters/pdf2doc.sh"

# --- LOAD MASTER DEPLOY FUNCTIONS ---
[ -f ~/KDCN37K/Configs/deploy-functions.sh ] && source ~/KDCN37K/Configs/deploy-functions.sh
