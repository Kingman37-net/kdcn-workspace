#!/bin/bash

# ==============================================
# KDCN TERMUX CLEANUP v3.0
# Cleans KDCN37K, KDCN47K, system caches & npm
# ==============================================

set -e

echo "============================================"
echo "   🧹 KDCN TERMUX CLEANUP v3.0"
echo "============================================"
echo ""

# Show current usage
echo "📊 Current disk usage:"
du -sh ~
echo ""

# Confirm
read -p "⚠️  Clean caches, compress Git, and remove junk? (y/n) " confirm
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
    echo "❌ Cancelled."
    exit 0
fi

# 1. Termux system caches
echo ""
echo "[1/5] Cleaning Termux package caches..."
pkg autoclean -y 2>/dev/null || true
pkg clean -y 2>/dev/null || true
echo "✅ Done."

# 2. User cache
echo ""
echo "[2/5] Removing ~/.cache/* ..."
rm -rf ~/.cache/*
echo "✅ Done."

# 3. npm cache (if npm exists)
if command -v npm &> /dev/null; then
    echo ""
    echo "[3/5] Cleaning npm cache..."
    npm cache clean --force
    echo "✅ Done."
else
    echo ""
    echo "[3/5] npm not found – skipping."
fi

# 4. Clean each project
for project in KDCN37K KDCN47K; do
    if [[ -d ~/$project ]]; then
        echo ""
        echo "[*] Processing $project ..."

        # a) Git garbage collection
        if [[ -d ~/$project/.git ]]; then
            echo "    - Compressing Git repository..."
            cd ~/$project
            git gc --aggressive --prune=now
            cd ~
        fi

        # b) Go module cache (if GoWorkspace/pkg exists)
        if [[ -d ~/$project/Tools/GoWorkspace/pkg ]]; then
            echo "    - Cleaning Go module cache..."
            rm -rf ~/$project/Tools/GoWorkspace/pkg/
        fi

        # c) Python bytecode & cache
        echo "    - Removing Python __pycache__ and .pyc files..."
        find ~/$project -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
        find ~/$project -name "*.pyc" -delete 2>/dev/null || true

        echo "✅ $project cleaned."
    fi
done

# 5. Final display
echo ""
echo "============================================"
echo "✅ Cleanup complete! New usage:"
du -sh ~
echo ""
echo "📊 Detailed breakdown (ncdu):"
ncdu ~ --exclude .cache --exclude .oh-my-zsh -o - | head -20
echo ""
echo "============================================"
echo "🎉 All done. You can also run 'dust -d 1 -r' manually."
