#!/data/data/com.termux/files/usr/bin/bash

cp \
~/KDCN37K/Backups/Keyboard/termux.properties \
~/.termux/

cp \
~/KDCN37K/Backups/Keyboard/bashrc.backup \
~/.bashrc

termux-reload-settings

echo "[✓] Keyboard Restored"
