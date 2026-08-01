# ==========================================
# KDCN37K PROFESSIONAL DASHBOARD
# ==========================================

clear

# Blue Main Banner
echo -e "\e[1;34m"
toilet -f future "KINGMAN"
echo -e "\e[1;34m"
toilet -f small "DIGITAL CYBER NETWORK"
echo -e "\e[0m"

echo ""

# Purple Labels + Yellow Values
echo -e "\e[1;35mUser:      \e[1;33mKINGMAN_DIGITAL\e[0m"
echo -e "\e[1;35mWorkspace: \e[1;33mKDCN37K\e[0m"
echo -e "\e[1;35mCloud:     \e[1;33mGoogle Drive ✓\e[0m"
echo -e "\e[1;35mBackup:    \e[1;33mReady ✓\e[0m"

echo ""

# White Date
echo -e "\e[1;37mDate: $(date '+%A, %B %d, %Y')\e[0m"

# Red Time
echo -e "\e[1;31mTime: $(date '+%I:%M %p')\e[0m"

# Green Battery
BATTERY=$(termux-battery-status 2>/dev/null | grep percentage | cut -d':' -f2 | tr -d ', }')

if [ ! -z "$BATTERY" ]; then
echo -e "\e[1;32mBattery: ${BATTERY}%\e[0m"
fi

echo ""

# Cyan Line
echo -e "\e[1;36m=========================================\e[0m"

echo ""

# Auto-start in workspace
cd ~/KDCN37K

# Cyan prompt
export PS1='\[\e[1;36m\]KINGMAN@\h \W \$ \[\e[0m\]'

# Aliases
alias kdcn='cd ~/KDCN37K'
alias tools='cd ~/KDCN37K/Tools'
alias cyber='cd ~/KDCN37K/CyberLab'
alias web='cd ~/KDCN37K/WebDev'
alias clients='cd ~/KDCN37K/Clients'
alias bot= 'cd ~/KDCN37K/groq-bot'
alias projects='cd ~/KDCN37K/Projects'

# Utilities
alias update='pkg update && pkg upgrade -y'
alias backup='rclone sync ~/KDCN37K gdrive:KDCN37K --exclude "**/.git/**"'
alias ll='ls -lah'
alias kdcn-tree='tree ~/KDCN37K'
alias menu='bash ~/KDCN37K/Core/kdcn'
alias home='cd ~'

# Welcome Message
echo -e "${GREEN}KDCN37K Workspace Loaded Successfully ✓${NC}"
echo ""
