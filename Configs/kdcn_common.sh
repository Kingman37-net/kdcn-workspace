# ==========================================
# KDCN37K SHARED CONFIGURATION
# Loaded by both .bashrc and .zshrc
# Maintainer: KENNEDY KITANGA (KINGMAN KE)
# ==========================================

# --- BANNER & DASHBOARD ---
clear

echo -e "\e[1;34m"
toilet -f future "KINGMAN"
echo -e "\e[1;34m"
toilet -f smblock "DIGITAL CYBER NETWORK"
echo -e "\e[0m"
echo ""

echo -e "\e[1;35mUser:      \e[1;33mKINGMAN_DIGITAL\e[0m"
echo -e "\e[1;35mWorkspace: \e[1;33mKDCN37K\e[0m"
echo -e "\e[1;35mCloud:     \e[1;33mGoogle Drive ✓\e[0m"
echo -e "\e[1;35mBackup:    \e[1;33mReady ✓\e[0m"
echo ""

echo -e "\e[1;37mDate: $(date '+%A, %B %d, %Y')\e[0m"
echo -e "\e[1;31mTime: $(date '+%I:%M %p')\e[0m"

BATTERY=$(termux-battery-status 2>/dev/null | grep -o '"percentage":[0-9]*' | cut -d: -f2)
if [ -n "$BATTERY" ]; then
    echo -e "\e[1;32mBattery: ${BATTERY}%\e[0m"
fi

echo ""
echo -e "\e[1;36m=========================================\e[0m"
echo ""

# --- AUTO-CD TO WORKSPACE ---
cd ~/KDCN37K

# --- ENVIRONMENT ---
export BOT_BASE="$HOME/KDCN37K/AI/groq-bot"
export GOPATH="$HOME/KDCN37K/Tools/GoWorkspace"
export PATH="$PATH:$GOPATH/bin"

# --- ALIASES ---
[ -f ~/KDCN37K/Configs/aliases.sh ] && source ~/KDCN37K/Configs/aliases.sh

# --- DEPLOYMENT FUNCTION ---
deploy-kdcn() {
    echo "🚀 Deploying KDCN37K updates..."
    cd ~/KDCN37K
    git add .
    git commit -m "Automated deployment: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ KDCN37K Git push complete."

    echo "🚀 Deploying KDCN updates..."
    cd ~/KDCN
    git add .
    git commit -m "Automated deployment: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ KDCN Git push complete."

    echo "🚀 Deploying KDCN47K updates..."
    cd ~/KDCN47K
    git add .
    git commit -m "Automated deployment: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ KDCN47K Git push complete."

    echo "🚀 Deploying KDCN-DIGITAL-SYSTEM..."
    cd ~/kingman-site/KDCN-DIGITAL-SYSTEM
    git add .
    git commit -m "Automated deployment: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ KDCN-DIGITAL-SYSTEM complete."

    echo "🚀 Deploying KDCN-store..."
    cd ~/kingman-site/KDCN-store
    git add .
    git commit -m "Automated deployment: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ KDCN-store complete."

    echo "🚀 Deploying 99-ARCHIVE-ORIGINALS..."
    cd ~/kingman-site/99-ARCHIVE-ORIGINALS
    git add .
    git commit -m "Automated deployment: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ 99-ARCHIVE-ORIGINALS complete."

    echo "🚀 Deploying kingman-digital-website..."
    cd ~/kingman-site/KDCN-web
    git add .
    git commit -m "Automated deployment: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin Root
    echo "✅ kingman-digital-website complete."

    echo "🚀 Deploying kdcn-logo-kit..."
    cd ~/kingman-site/KDCN-logo-kit
    git add .
    git commit -m "Automated deployment: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ kdcn-logo-kit complete."

    echo "🚀 Deploying cto-website..."
    cd ~/kingman-site/CTO-HUB-WEB
    git add .
    git commit -m "Automated deployment: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ cto-website complete."

    echo "🚀 Deploying kdcn-platform..."
    cd ~/kingman-site/KDCN-platform
    git add .
    git commit -m "Auto-update: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ kdcn-platform complete."

    echo "🚀 Deploying KDCN-Digital-Platform..."
    cd ~/kingman-site/KDCN-Digital-Platform
    git add .
    git commit -m "Auto-update: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ KDCN-Digital-Platform complete."

    echo "🚀 Deploying KDCN-internal-docs..."
    cd ~/kingman-site/KDCN-internal-docs
    git add .
    git commit -m "Auto-update: $(date '+%Y-%m-%d %H:%M')" || echo "No changes."
    git push origin main
    echo "✅ KDCN-internal-docs complete."

    echo ""
    echo "🎉 Full deployment done!"
}

echo -e "\e[1;32mKDCN37K Workspace Loaded Successfully ✓\e[0m"
echo ""
