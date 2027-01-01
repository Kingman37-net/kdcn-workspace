# !/data/data/com.termux/files/usr/bin/bash

# =============================================
# KDCN37K CONTROL CENTER v3.0
# Enterprise Edition
# Maintainer: KINGMAN KE
# =============================================

# Load Theme
bash ~/KDCN37K/Theme/banner.sh

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
PURPLE='\033[0;35m'
WHITE='\033[1;37m'
NC='\033[0m' # No Color

# --- FUNCTION: Show Sub-Menus ---
show_system() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}            SYSTEM MANAGEMENT             >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) System Info"
    echo " 2) Package Update"
    echo " 3) Storage Usage"
    echo " 4) Processes"
    echo " 5) Battery Info"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt in
        1) bash ~/KDCN37K/Scripts/system-info.sh ;;
        2) pkg update && pkg upgrade -y ;;
        3) df -h /data ;;
        4) top -n 1 ;;
        5) termux-battery-status ;;
        0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}

show_backup() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}         BACKUP & RECOVERY                >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) Backup Workspace (Google Drive)"
    echo " 2) Restore Workspace"
    echo " 3) Backup Logs"
    echo " 4) Manifest Viewer"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt in
case $sub_opt in
        1) bash ~/KDCN37K/Scripts/osint-center.sh ;;
        2) nmap -sV scanme.nmap.org ;;
        3) sqlmap -h ;;
        4) echo "John the Ripper removed. Use hashcat instead.">
        5) echo "Payload generator coming soon." ;;
        0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}

show_webdev() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}           WEB DEVELOPMENT                >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) Open Live Website (GitHub Pages)"
    echo " 2) Create New Project"
    echo " 3) PHP Tools"
    echo " 4) Database Tools"
    echo " 5) Web Scanner (Nikto)"
    echo " 6) WebSift (Website OSINT)"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt

    case $sub_opt in
        1)
            echo "🌐 Opening KDCN Digital Platform..."
            am start -a android.intent.action.VIEW -d https://k>
            read -p "Press Enter to return..."
            ;;
        2)
            read -p "📁 Project name: " pname
            mkdir -p ~/KDCN37K/WebDev/$pname
            echo "✅ Project created at ~/KDCN37K/WebDev/$pname"
            read -p "Press Enter to continue..."
            ;;
        3)
            echo "🐘 PHP Version:"
            php -v
            read -p "Press Enter to continue..."
            ;;
        4)
            echo "🗄️ SQLite Version:"
            sqlite3 --version
            read -p "Press Enter to continue..."
            ;;
        5)
            echo "🔍 Running Nikto web scanner on localhost..."
            nikto -h localhost
            read -p "Press Enter to continue..."
            ;;
        6)
            echo "🌐 Running WebSift (Website OSINT)..."
            if [ -f ~/KDCN37K/Tools/OSINT/WebSift/websift.sh ];>
                cd ~/KDCN37K/Tools/OSINT/WebSift
else
                echo "❌ WebSift not found. Install it with:"
                echo "cd ~/KDCN37K/Tools/OSINT && git clone htt>
            fi
            read -p "Press Enter to continue..."
            ;;
        0)
            return
            ;;
        *)
            echo "❌ Invalid option."
            read -p "Press Enter to continue..."
            ;;
    esac
}

show_ubuntu() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}          UBUNTU ENVIRONMENT              >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) Start Ubuntu"
    echo " 2) Ubuntu Shell"
    echo " 3) Install App"
    echo " 4) Configure"
    echo " 5) Stop Ubuntu"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt in
        1) proot-distro login ubuntu ;;
        2) proot-distro login ubuntu -- bash ;;
        3) echo "Run inside Ubuntu: apt install <package>" ;;
        4) echo "Configuring Ubuntu..." ;;
        5) echo "Ubuntu stopped." ;;
        0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}
show_tools() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}              TOOLS                       >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) Text Editor (Nano)"
    echo " 2) File Manager"
    echo " 3) PDF Tools"
    echo " 4) Image Tools"
    echo " 5) Converter"
    echo " 6) Subfinder (Subdomain Discovery)"
    echo " 7) Mr. Crawley (Website Crawler)"
    echo " 8) YTConverter (YouTube Downloader)"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt in
        1) nano ;;
        2) mc ;;
        3) echo "PDF tools coming soon." ;;
        4) convert --version ;;
        5) echo "Converter tools coming soon." ;;
        6) echo "🔍 Subfinder Subdomain Discovery"
    read -p "Enter domain (e.g., example.com): " domain
    echo "Scanning $domain..."
    subfinder -d "$domain" -o ~/KDCN37K/Reports/subfinder_$(dat>
    echo "✅ Results saved to ~/KDCN37K/Reports/subfinder_*.txt"
    read -p "Press Enter to continue..."
    ;;
        7)
    echo "🕷️ Mr. Crawley Website Crawler"
    read -p "Enter target URL (e.g., https://example.com): " url
    cd ~/KDCN37K/Tools/OSINT/mr_crawley
    python crawley.py -u "$url" -o ~/KDCN37K/Reports/crawley_$(>
    echo "✅ Results saved to ~/KDCN37K/Reports/crawley_*.txt"
    read -p "Press Enter to continue..."
     ;;
        8)
    echo "🎥 YTConverter – YouTube Downloader"
    cd ~/KDCN37K/Tools/ytconverter/standalone
    python ytconverter.py
    read -p "Press Enter to continue..."
    ;;
    0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}show_automation() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}           AUTOMATION                     >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) Task Scheduler (Cron)"
    echo " 2) Auto Backup"
    echo " 3) Script Creator"
    echo " 4) Cron Jobs"
    echo " 5) Workflow Manager"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt in
        1) crontab -e ;;
        2) bash ~/KDCN37K/Scripts/backup.sh ;;
        3) read -p "Script name: " sname; touch ~/KDCN37K/Scrip>
        4) crontab -l ;;
        5) echo "Workflow manager coming soon." ;;
        0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}

show_security() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}           SECURITY                       >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) SSH Manager"
    echo " 2) GPG Manager"
    echo " 3) Password Vault"
    echo " 4) Firewall Check"
    echo " 5) File Integrity"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt in
        1) ssh -T git@github.com ;;
        2) gpg --list-keys ;;
        3) echo "Password vault coming soon." ;;
        4) iptables -L ;;
        5) echo "File integrity coming soon." ;;
        0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}show_git() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}           GIT & GITHUB                   >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) Clone Repo"
    echo " 2) Repo Status"
    echo " 3) Add & Commit"
    echo " 4) Push Changes"
    echo " 5) Pull Updates"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt in
        1) read -p "Repo URL: " url; git clone $url ;;
        2) git status ;;
        3) git add .; read -p "Message: " m; git commit -m "$m">
        4) git push ;;
        5) git pull ;;
        0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}

show_python() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}           PYTHON LAB                     >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) Run Script"
    echo " 2) Virtual Env"
    echo " 3) Install Module"
    echo " 4) Requirements"
    echo " 5) Python REPL"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt in
        1) read -p "Script path: " sp; python $sp ;;
        2) python -m venv venv ;;
        3) read -p "Module: " mod; pip install $mod ;;
        4) pip install -r requirements.txt ;;
        5) python ;;
        0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}

show_ai() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}           AI TOOLS                       >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) AI Chat (Agent)"
    echo " 2) Code Assistant"
    echo " 3) Prompt Manager"
    echo " 4) Model Hub"
    echo " 5) API Tools"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt

    case $sub_opt in
        1)
            echo "🤖 Launching AI Chat Agent..."
            if [ -f ~/KDCN37K/AI/Agents/assistant.py ]; then
                python ~/KDCN37K/AI/Agents/assistant.py
            else
                echo "❌ Agent script not found. Run the AI Div>
            fi
            ;;
        2)
            echo "💻 Code Assistant (coming soon)"
            echo "You can add a specialized code agent in ~/KDC>
            read -p "Press Enter to return..."
            ;;
        3)
            echo "📂 Prompt Manager"
            echo "Prompts are stored in ~/KDCN37K/AI/Prompts/"
            ls -la ~/KDCN37K/AI/Prompts/ 2>/dev/null || echo "N>
            read -p "Press Enter to return..."
            ;;
        4)
            echo "🧠 Model Hub"
            echo "Models are stored in ~/KDCN37K/AI/Models/"
            ls -la ~/KDCN37K/AI/Models/ 2>/dev/null || echo "No>
            echo "To download models, visit: https://huggingfac>
            read -p "Press Enter to return..."
            ;;
        5)
            echo "🔌 API Tools"
            echo "Current API keys (hidden):"
            if [ -f ~/KDCN37K/AI/Configs/api_keys.env ]; then
                echo "✅ API config file exists at ~/KDCN37K/AI>
                echo "You can edit it to add your Groq/OpenAI/O>
            else
                echo "⚠️  No API config file found."
                echo "Create one at ~/KDCN37K/AI/Configs/api_ke>
                echo "Example:"
                echo "GROQ_API_KEY=your_key_here"
                echo "OPENAI_API_KEY=your_key_here"
            fi
            read -p "Press Enter to return..."
            ;;
        0)
            returnreturn
            ;;
        *)
            echo "❌ Invalid option."
            read -p "Press Enter to continue..."
            ;;
    esac
}

show_notes() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}           NOTES & DOCS                   >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) Create Note"
    echo " 2) View Notes"
    echo " 3) Docs Manager"
    echo " 4) Templates"
    echo " 5) Snippets"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt in
        1) read -p "Note name: " n; nano ~/KDCN37K/Docs/$n.txt >
        2) ls ~/KDCN37K/Docs/ ;;
        3) echo "Docs Manager coming soon." ;;
        4) echo "Templates coming soon." ;;
        5) echo "Snippets coming soon." ;;
        0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}

show_settings() {
    clear
    bash ~/KDCN37K/Theme/banner.sh
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}           SETTINGS                       >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo " 1) Termux Settings"
    echo " 2) Shell Settings"
    echo " 3) Aliases Manager"
    echo " 4) Appearance"
    echo " 5) Preferences"
    echo " 6) Disk Cleanup (dc)"
    echo " 0) Back to Main Menu"
    echo -e "${CYAN}═══════════════════════════════════════════>
    read -p "Select option: " sub_opt
    case $sub_opt inread -p "Select option: " sub_opt
    case $sub_opt in
        1) termux-info ;;
        2) nano ~/.bashrc ;;
        3) nano ~/.bashrc ;;
        4) bash ~/KDCN37K/Theme/kdcn-theme.sh ;;
        5) echo "Preferences coming soon." ;;
        6) bash ~/KDCN37K/Scripts/cleanup.sh ;;
        0) return ;;
        *) echo "Invalid option." ;;
    esac
    read -p "Press Enter to continue..."
}

# --- MAIN MENU LOOP ---
while true; do
    clear
    bash ~/KDCN37K/Theme/banner.sh

    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE}     KDCN37K CONTROL CENTER v3.0          >
    echo -e "${WHITE}          Enterprise Edition              >
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${YELLOW}MAIN MENU${NC}"
    echo -e "${CYAN}[01]${NC} SYSTEM"
    echo -e "${CYAN}[02]${NC} BACKUP & RECOVERY"
    echo -e "${CYAN}[03]${NC} CYBER LAB"
    echo -e "${CYAN}[04]${NC} WEB DEVELOPMENT"
    echo -e "${CYAN}[05]${NC} UBUNTU ENVIRONMENT"
    echo -e "${CYAN}[06]${NC} DESKTOP ENVIRONMENT"
    echo -e "${CYAN}[07]${NC} TOOLS"
    echo -e "${CYAN}[08]${NC} NETWORK"
    echo -e "${CYAN}[09]${NC} AUTOMATION"
    echo -e "${CYAN}[10]${NC} SECURITY"
    echo -e "${CYAN}[11]${NC} GIT & GITHUB"
    echo -e "${CYAN}[12]${NC} PYTHON LAB"
    echo -e "${CYAN}[13]${NC} AI TOOLS"
    echo -e "${CYAN}[14]${NC} NOTES & DOCS"
    echo -e "${CYAN}[15]${NC} SETTINGS"
    echo ""
    echo -e "${GREEN}QUICK ACTIONS${NC}"
    echo -e "${GREEN}[B]${NC} Backup Now"
    echo -e "${GREEN}[U]${NC} System Update"
    echo -e "${GREEN}[S]${NC} System Status"
    echo -e "${GREEN}[E]${NC} Exit"
    echo -e "${CYAN}═══════════════════════════════════════════>
    echo -e "${WHITE} \"Take Risk, Not Shortcuts.\" ${NC}"
    echo -e "${CYAN}═══════════════════════════════════════════>

    read -p "Select option: " opt

    case $opt in
        1|01) show_system ;;
        2|02) show_backup ;;
        3|03) show_cyberlab ;;
        4|04) show_webdev ;;
        5|05) show_ubuntu ;;
        6|06) show_desktop ;;
        7|07) show_tools ;;
        8|08) show_network ;;
        9|09) show_automation ;;
        10) show_security ;;
        11) show_git ;;
        12) show_python ;;
        13) show_ai ;;
        14) show_notes ;;
        15) show_settings ;;
        B|b) bash ~/KDCN37K/Backups/backup.sh ; read -p "Press >
        U|u) pkg update && pkg upgrade -y ; read -p "Press Ente>
        S|s) bash ~/KDCN37K/Scripts/health-monitor.sh ; read -p>
        E|e) echo "Exiting KDCN37K Control Center..."; exit 0 ;;
        *) echo "Invalid option."; read -p "Press Enter to cont>
    esac
done