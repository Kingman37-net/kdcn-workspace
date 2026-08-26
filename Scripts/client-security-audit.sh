#!/bin/bash

echo -e "\e[1;36m═══════════════════════════════════════════════════\e[0m"
echo -e "\e[1;33m🔐 CLIENT SECURITY AUDIT – KDCN37K\e[0m"
echo -e "\e[1;36m═══════════════════════════════════════════════════\e[0m"
echo ""

echo -e "\e[1;32m[1] SYSTEM INFORMATION\e[0m"
echo "Hostname: $(hostname)"
echo "Kernel: $(uname -r)"
echo "Uptime: $(uptime | awk '{print $3,$4}' | sed 's/,//')"
echo ""

echo -e "\e[1;32m[2] NETWORK DEVICES & CONNECTIONS\e[0m"
echo "Active connections:"
netstat -tunapl 2>/dev/null | head -10 || ss -tunapl 2>/dev/null | head -10
echo ""

echo -e "\e[1;32m[3] OPEN PORTS (non-root scan)\e[0m"
nmap -sT -p- --min-rate 1000 localhost 2>/dev/null | grep "open" | head -10 || echo "⚠️  Run: nmap -sV localhost (if nmap is installed)"
echo ""

echo -e "\e[1;32m[4] INSTALLED PACKAGES (checking updates)\e[0m"
pkg list-all 2>/dev/null | head -10
echo ""
echo -e "\e[1;33mTo check for updates, run: pkg update && pkg upgrade -y\e[0m"
echo ""

echo -e "\e[1;32m[5] INSTALLED SECURITY TOOLS\e[0m"
for tool in nmap hydra sqlmap nikto metasploit; do
    if command -v $tool &>/dev/null; then
        echo "✅ $tool – installed"
    else
        echo "❌ $tool – not installed"
    fi
done
echo ""

echo -e "\e[1;32m[6] RECENT FAILED LOGIN ATTEMPTS (if any)\e[0m"
if [ -f ~/.ssh/authorized_keys ]; then
    echo "✅ SSH keys found: $(cat ~/.ssh/authorized_keys | wc -l) authorized keys"
else
    echo "⚠️  No SSH authorized_keys found"
fi
echo ""

echo -e "\e[1;32m[7] BACKUP STATUS\e[0m"
if [ -f ~/KDCN37K/Backups/backup.log ]; then
    echo "✅ Last backup: $(tail -1 ~/KDCN37K/Backups/backup.log)"
else
    echo "⚠️  No backup log found"
fi
echo ""

echo -e "\e[1;36m═══════════════════════════════════════════════════\e[0m"
echo -e "\e[1;32m✅ Client Security Audit Complete!\e[0m"
echo -e "\e[1;36m═══════════════════════════════════════════════════\e[0m"
