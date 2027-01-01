#!/data/data/com.termux/files/usr/bin/bash

GITHUB_USERR="Kingman37-net"
REPO_NAME="kdcn-workspace"
BRANCH="main"
RAW_BASE="https://raw.githubusercontent.com/${GITHUB_USERR}/${REPO_NAME}/${BRANCH}"

BANNER_DEST="$HOME/banner.sh"
SRC_BANNER="$HOME/KDCN37K/Theme/V1/banner.sh"
FONTS_DIR="$HOME/.termux/fonts"

echo "[*] Installing required packages..."
pkg update -y && pkg install -y curl ncurses-utils

echo "[*] Preparing Termux directories..."
mkdir -p "$HOME/.termux" "$FONTS_DIR"

echo "[*] Installing latest banner.sh..."
if [ -f "$SRC_BANNER" ]; then
    cp -f "$SRC_BANNER" "$BANNER_DEST"
    chmod +x "$BANNER_DEST"
    echo "[✓] banner.sh installed from local repo!"
else
    echo "[!] Local banner.sh not found at $SRC_BANNER"
    exit 1
fi

echo "[*] Launching KDCN 37K Banner & Termux-style..."
exec bash "$BANNER_DEST"
