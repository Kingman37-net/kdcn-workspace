KDCN37K_PROFESSIONAL_DASHBOARD_FOR_bashrc

# ==========================================
# KDCN37K PROFESSIONAL DASHBOARD (bashrc)
# ==========================================

clear

# Blue Main Banner
echo -e "\e[1;34m"
toilet -f future "KINGMAN"
echo -e "\e[1;34m"
toilet -f small "DIGITAL CYBER NETWORK"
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

# Battery Status
BATTERY=$(termux-battery-status 2>/dev/null | grep -o '"percentage":[0-9]*' | cut -d: -f2)

if [ -n "$BATTERY" ]; then
    echo -e "\e[1;32mBattery: ${BATTERY}%\e[0m"
fi

echo ""
echo -e "\e[1;36m=========================================\e[0m"
echo ""

# Workspace
cd ~/KDCN37K

# Prompt
export PS1='\[\e[1;36m\]KINGMAN@\h \W \$ \[\e[0m\]'

# Environment
export BOT_BASE="$HOME/KDCN37K/AI/groq-bot"

# Workspace Aliases
alias kdcn='cd ~/KDCN37K'
alias tools='cd ~/KDCN37K/Tools'
alias cyber='cd ~/KDCN37K/CyberLab'
alias web='cd ~/KDCN37K/WebDev'
alias clients='cd ~/KDCN37K/Clients'
alias projects='cd ~/KDCN37K/Projects'
alias bot='cd ~/KDCN37K/AI/GroqBot'

# Utilities
alias update='pkg update && pkg upgrade -y'
alias backup='rclone sync ~/KDCN37K gdrive:KDCN37K --exclude "*.tar.gz"'
alias ll='ls -lah'
alias kdcn-tree='tree ~/KDCN37K'
alias menu='bash ~/KDCN37K/Core/kdcn'
alias home='cd ~'

echo -e "\e[1;32mKDCN37K Workspace Loaded Successfully ✓\e[0m"
echo ""