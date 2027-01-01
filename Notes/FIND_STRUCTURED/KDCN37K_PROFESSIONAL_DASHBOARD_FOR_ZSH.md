# ==========================================
# KDCN37K PROFESSIONAL DASHBOARD (ZSH)
# ==========================================

# --- Oh My Zsh ---
export ZSH="$HOME/.oh-my-zsh"

# --- Theme ---
ZSH_THEME="robbyrussell"  # Not used – we override PROMPT below

# --- Plugins ---
plugins=( zsh-autosuggestions zsh-syntax-highlighting )

source $ZSH/oh-my-zsh.sh

# --- KINGMAN DASHBOARD (Runs once per session) ---
if [[ -z "$KDCN_DASHBOARD_LOADED" ]]; then
    clear

    # Blue Main Banner
    echo -e "\e[1;34m"
    toilet -f future "KINGMAN"
    echo -e "\e[1;34m"
    toilet -f future "DIGITAL CYBER NETWORK"
    echo -e "\e[0m"

    echo ""
    echo -e "\e[1;35mUser:      \e[1;33mKINGMAN_DIGITAL\e[0m"
    echo -e "\e[1;35mWorkspace: \e[1;33mKDCN37K\e[0m"
    echo -e "\e[1;35mCloud:     \e[1;33mGoogle Drive ✓\e[0m"
    echo -e "\e[1;35mBackup:    \e[1;33mReady ✓\e[0m"
    echo ""

    echo -e "\e[1;37mDate: $(date '+%A, %B %d, %Y')\e[0m"
    echo -e "\e[1;31mTime: $(date '+%I:%M %p')\e[0m"

    # Battery
    BATTERY=$(termux-battery-status 2>/dev/null | grep -o '"percentage>
    if [ -n "$BATTERY" ]; then
        echo -e "\e[1;32mBattery: ${BATTERY}%\e[0m"
    fi

    echo ""
    echo -e "\e[1;36m=========================================\e[0m"
    echo ""

    cd ~/KDCN37K
    echo -e "\e[1;32mKDCN37K Workspace Loaded Successfully ✓\e[0m"
    echo ""

    # Prevent dashboard from reloading on every new session
    export KDCN_DASHBOARD_LOADED=1
fi

# --- PROMPT (Corrected for Zsh) ---
# %m = hostname, %~ = current directory (shortened)
# %F{...} = foreground color, %f = reset color
PROMPT='%F{cyan}KINGMAN@%m %~ %F{yellow}waiting...%f %F{reset}%f%f$ '

# Or if you prefer the old cyan style:
# PROMPT='%F{cyan}KINGMAN@%m %~ %f$ '

# --- Aliases ---
alias kdcn='cd ~/KDCN37K'
alias tools='cd ~/KDCN37K/Tools'
alias cyber='cd ~/KDCN37K/CyberLab'
alias web='cd ~/KDCN37K/WebDev'
alias clients='cd ~/KDCN37K/Clients'
alias projects='cd ~/KDCN37K/Projects'
alias subscan="subfinder -d "
alias bot='cd ~/KDCN37K/AI/GroqBot/groq-bot'

alias update='pkg update && pkg upgrade -y'
alias backup='rclone sync ~/KDCN37K gdrive:KDCN37K --exclude "*.tar.gz>
alias ll='ls -lah'
alias kdcn-tree='tree ~/KDCN37K'
alias menu='bash ~/KDCN37K/Core/kdcn'
alias home='cd ~'

# --- Environment ---
export BOT_BASE="$HOME/KDCN37K/AI/GroqBot/groq-bot"
export KDCN_HOME="$HOME/KDCN37K"
export GOPATH="$HOME/KDCN37K/Tools/GoWorkspace"
export PATH="$PATH:$GOPATH/bin"
