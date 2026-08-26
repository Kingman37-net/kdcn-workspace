#!/data/data/com.termux/files/usr/bin/bash

while true; do
clear

echo "══════════════════════════════════════"
echo "          🛠️ KDCN37K OSINT CENTER"
echo "══════════════════════════════════════"
echo ""
echo "1. 👤 GhostTrack"
echo "2. 🔍 UserFinder"
echo "3. 🌐 tookie-osint"
echo "4. 📂 List Installed OSINT Tools"
echo "0. ⬅ Back"
echo ""
read -p "Select: " choice

case $choice in
1)
    cd ~/KDCN37K/Tools/OSINT/GhostTrack || continue
    python GhostTR.py
    read -p "Press Enter to continue..."
    ;;

2)
    cd ~/KDCN37K/Tools/OSINT/UserFinder || continue
    bash UserFinder.sh
    read -p "Press Enter to continue..."
    ;;

3)
    cd ~/KDCN37K/Tools/OSINT/tookie-osint || continue
    python brib.py
    read -p "Press Enter to continue..."
    ;;

4)
    tree ~/KDCN37K/Tools/OSINT -L 2
    read -p "Press Enter to continue..."
    ;;

0)
    break
    ;;

*)
    echo "Invalid option."
    sleep 1
    ;;
esac

done
