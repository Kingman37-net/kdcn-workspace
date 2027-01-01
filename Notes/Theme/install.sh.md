# !/data/data/com.termux/files/usr/bin/bash

GITHUB_USERRR="Kingman37-net"
REPO_NAME="kdcn-workspace"
BRANCH="main"

RAW_BASE="https://raw.githubusercontent.com/${GITHUB_USERRR}/${REPO_NAME}/${BRANCH}"
BANNER_DEST="$HOME/banner.sh"
FONTS_DIR="$HOME/.termux/fonts"

echo "[*] Installing required packages..."
pkg update -y && pkg install -y curl ncurses-utils

echo "[*] Preparing Termux directories..."
mkdir -p "$HOME/.termux" "$FONTS_DIR"

echo "[*] Downloading latest banner.sh..."
if curl -fsSL "${RAW_BASE}/banner.sh" -o "${BANNER_DEST}.tmp"; then
    mv -f "${BANNER_DEST}.tmp" "$BANNER_DEST"
    chmod +x "$BANNER_DEST"
    echo "[✓] banner.sh updated successfully!"
else
    rm -f "${BANNER_DEST}.tmp"
    echo "[!] Failed to download banner.sh. Check repository URL or internet connection."
    exit 1
fi

echo "[*] Launching KDCN 37K Banner & Termux-style..."
exec bash "$BANNER_DEST"