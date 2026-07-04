#!/data/data/com.termux/files/usr/bin/bash

clear

echo -e "\e[1;34m"
toilet -f future "KINGMAN"
toilet -f small "DIGITAL CYBER NETWORK"
echo -e "\e[0m"

echo
echo "=============================================="
echo "           KDCN37K CONTROL CENTER"
echo "=============================================="
echo

echo "[01] 🖥  System"
echo "[02] 💾 Backup"
echo "[03] 🛡  Cyber Lab"
echo "[04] 🌐 Web Development"
echo "[05] 🐍 Python"
echo "[06] 📦 Projects"
echo "[07] ⚙ Settings"
echo "[08] ☁ Cloud"
echo "[09] 🔄 Update"
echo "[10] 🧹 Clean System"
echo "[11] 📊 Status"
echo "[00] Exit"

echo
read -p "Select Option > " opt

case $opt in

1|01)
bash ~/KDCN37K/Scripts/system.sh
;;

2|02)
bash ~/KDCN37K/Scripts/backup.sh
;;

3|03)
bash ~/KDCN37K/Scripts/cyber.sh
;;

4|04)
bash ~/KDCN37K/Scripts/webdev.sh
;;

5|05)
python
;;

6|06)
cd ~/KDCN37K/Projects
;;

7|07)
nano ~/.bashrc
;;

8|08)
rclone lsd gdrive:
;;

9|09)
pkg update && pkg upgrade -y
;;

10)
bash ~/KDCN37K/Scripts/cleanup.sh
;;

11)
# bash ~/KDCN37K/Scripts/system-info.sh
;;

0|00)
exit
;;

*)
echo "Invalid option."
;;

esac
