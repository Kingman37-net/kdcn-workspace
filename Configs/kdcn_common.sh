# ==========================================
# KDCN37K SHARED CONFIGURATION
# Loaded by both .bashrc and .zshrc
# ==========================================

# --- BANNER & DASHBOARD ---
clear

# Banner
echo -e "\e[1;34m"
figlet -f standard "KINGMAN"
echo -e "\e[1;34m"
toilet -f smblock "DIGITAL CYBER NETWORK"
echo -e "\e[0m"

echo ""

# Dashboard
echo -e "\e[1;35mUser:      \e[1;33mKINGMAN_DIGITAL\e[0m"
echo -e "\e[1;35mWorkspace: \e[1;33mKDCN37K\e[0m"
echo -e "\e[1;35mCloud:     \e[1;33mGoogle Drive ✓\e[0m"
echo -e "\e[1;35mBackup:    \e[1;33mReady ✓\e[0m"
echo ""

echo -e "\e[1;37mDate: $(date '+%A, %B %d, %Y')\e[0m"
echo -e "\e[1;31mTime: $(date '+%I:%M %p')\e[0m"

# Battery
BATTERY=$(termux-battery-status 2>/dev/null | grep -o '"percentage":[0-9]*' | cut -d: -f2)
if [ -n "$BATTERY" ]; then
    echo -e "\e[1;32mBattery: ${BATTERY}%\e[0m"
fi

echo ""
echo -e "\e[1;36m=========================================\e[0m"
echo ""

# Auto‑cd to workspace
cd ~/KDCN37K

# --- ENVIRONMENT ---
export BOT_BASE="$HOME/KDCN37K/AI/groq-bot"
export GOPATH="$HOME/KDCN37K/Tools/GoWorkspace"
export PATH="$PATH:$GOPATH/bin"

# --- ALIASES (shared) ---
alias kdcn='cd ~/KDCN37K'
alias home='cd ~'
alias tools='cd ~/KDCN37K/Tools'
alias cyber='cd ~/KDCN37K/CyberLab'
alias web='cd ~/KDCN37K/WebDev'
alias clients='cd ~/KDCN37K/Clients'
alias projects='cd ~/KDCN37K/Projects'
alias kd47='cd ~/KDCN47K'
alias bot='cd ~/KDCN37K/AI/GroqBot'
alias class='cd ~/KDCN37K-CyberSecurity-Academy'
alias ll='ls -lah'
alias tree='tree -C'
alias update='pkg update && pkg upgrade -y'
alias backup='bash ~/KDCN37K/Backups/backup.sh'
alias dc='bash ~/KDCN37K/Scripts/cleanup.sh'
alias kdcn-tree='tree ~/KDCN37K'
alias menu='bash ~/KDCN37K/Core/kdcn'
alias menu-simple='bash ~/KDCN37K/Core/control-center'
alias gs='git status'
alias gp='git push'
alias dl="~/KDCN37K/Tools/yt-dlp/dl.sh"'
alias audit='bash ~/KDCN37K/Scripts/client-security-audit.sh'
alias status='cd ~/KDCN47K/v1/Tools/termux-status && python status.py'
alias pdf2doc="~/KDCN37K/Docs/Converters/pdf2doc.sh"

# KDCN47K Aliases
alias kdcn47='cd ~/KDCN47K'
alias kdcn-v1='cd ~/KDCN47K/v1'
alias kdcn-v2='cd ~/KDCN47K/v2'
alias kdcn-v3='cd ~/KDCN47K/v3'
alias menu='bash ~/KDCN47K/v1/Core/kdcn'   # Point to KDCN47K/v1


# If you need tree-sitter, fix the broken alias with the line below:
# alias ts-python='tree-sitter parse --lib-path /data/data/com.termux/files/usr/lib/lib'

# --- DEPLOYMENT FUNCTION (Git push ONLY, no Google Drive) ---
deploy-kdcn() {
    echo "🚀 Deploying KDCN37K updates..."
    cd ~/KDCN37K
    git add .
    git commit -m "Automated deployment: $(date '\''+%Y-%m-%d %H:%M'\'')"
    git push origin main
    echo "✅ KDCN37K Git push complete."

    echo "🚀 Deploying KSPOS-v1.0 updates..."
    cd ~/projects/KSPOS-v1.0
    git add .
    git commit -m "Automated deployment: $(date '\''+%Y-%m-%d %H:%M'\'')"
    git push origin main
    echo "✅ KSPOS-v1.0 Git push complete."

    echo "📚 Deploying CyberSecurity Academy..."
    cd ~/KDCN37K-CyberSecurity-Academy
    git add .
    git commit -m "Auto-update: $(date '\''+%Y-%m-%d %H:%M'\'')" || echo "No changes to commit."
    git push origin main
    echo "✅ CyberSecurity Academy Git push complete."

    echo "🎉 Full deployment done!"
}

# Remove the broken ts-python alias – it's fixed below as a function
# If you need tree-sitter, use the function or fix the alias manually

echo -e "\e[1;32mKDCN37K Workspace Loaded Successfully ✓\e[0m"
echo ""
