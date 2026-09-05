#!/data/data/com.termux/files/usr/bin/bash

echo "================================="
echo "Installing KDCN37K Keyboard..."
echo "================================="

mkdir -p ~/.termux

cp termux.properties ~/.termux/

if ! grep -q "Keyboard/aliases.sh" ~/.bashrc; then
echo "" >> ~/.bashrc
echo "# KDCN37K Keyboard" >> ~/.bashrc
echo "source ~/KDCN37K/Keyboard/aliases.sh" >> ~/.bashrc
fi

termux-reload-settings

echo ""
echo "[✓] Keyboard Installed Successfully"
