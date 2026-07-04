#!/data/data/com.termux/files/usr/bin/bash

echo "===================================="
echo "KDCN37K Recovery System"
echo "===================================="

pkg update -y
pkg upgrade -y

pkg install git python nano tree curl wget rclone openssh proot-distro -y

mkdir -p ~/KDCN37K

echo ""
echo "Restoring Workspace..."
rclone sync gdrive:KDCN37K ~/KDCN37K --progress

echo ""
echo "Recovery Complete!"
