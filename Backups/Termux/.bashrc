# Clear the screen on startup
clear

# --- YOUR CUSTOM BRAND LOGO ---
echo "========================================"
echo "🐺 KINGMAN DIGITAL CYBER NETWORK💻"
echo "========================================"
echo ""
echo "User: KINGMAN_ DIGITAL"
echo "Workspace: KDCN37K"
echo "Cloud: Google Drive ✓"
echo "Backup: Ready ✓"
echo ""
echo "---------------------------"
echo "Date: $(date '+%A, %B %d, %Y')"
echo "Time: $(date '+%I:%M %p')"
# To show battery, install termux-api first (pkg install termux-api)
# echo "Battery: $(termux-battery-status | grep -o '"percentage":[0-9]*' | cut -d':' -f2)%"
echo "---------------------------"
echo ""

# --- SET YOUR CUSTOM PROMPT (The $ sign part) ---
export PS1='\[\e[1;32m\]KINGMAN@\h \W \$ \[\e[0m\]'

# --- QUICK COMMANDS (Aliases) ---
alias update='pkg update && pkg upgrade -y'
alias docs='cd ~/KDCN37K/Docs'
alias reports='cd ~/KDCN37K/Reports'
alias assets='cd ~/KDCN37K/Assets'
alias templates='cd ~/KDCN37K/Templates'

alias home='cd ~'
alias ll='ls -lah'
alias kdcn-tree='tree ~/KDCN37K'
alias backup='rclone sync ~/KDCN37K gdrive:KDCN37K'
alias tools='cd ~/KDCN37K/Tools'
alias cyber='cd ~/KDCN37K/CyberLab'
alias web='cd ~/KDCN37K/WebDev'
alias clients='cd ~/KDCN37K/Clients'
alias scripts='ls ~/storage/downloads'   # Change this to your scripts folder
alias download-sedia='echo "Download function here"'
alias ssis-campaign='echo "SIS Automation here"'
alias outreach='echo "Outreach tool here"'

