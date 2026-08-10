#!/bin/bash

echo "═══════════════════════════════════════════════"
echo "     KDCN37K TREE-SITTER HEALTH CHECK"
echo "═══════════════════════════════════════════════"

echo ""
echo "[1/4] Checking Tree-Sitter installation..."
if command -v tree-sitter &> /dev/null; then
    echo "✅ Tree-Sitter is installed"
    tree-sitter --version
else
    echo "❌ Tree-Sitter not found"
    exit 1
fi

echo ""
echo "[2/4] Checking directory structure..."
DIRS=("config" "grammars" "parsers" "queries" "scripts" "projects" "reports" "logs")
for dir in "${DIRS[@]}"; do
    if [ -d "$HOME/KDCN37K/Tools/TreeSitter/$dir" ]; then
        echo "✅ $dir/"
    else
        echo "❌ $dir/ missing"
    fi
done

echo ""
echo "[3/4] Checking available languages..."
tree-sitter dump-languages 2>/dev/null | head -20 || echo "⚠️  Run 'tree-sitter dump-languages' to see all"

echo ""
echo "[4/4] Checking configuration..."
if [ -f "$HOME/.config/tree-sitter/config.json" ]; then
    echo "✅ Config file found: ~/.config/tree-sitter/config.json"
else
    echo "⚠️  No config file found (run: tree-sitter init-config)"
fi

echo ""
echo "═══════════════════════════════════════════════"
echo "✅ KDCN37K Tree-Sitter Health Check Complete"
echo "═══════════════════════════════════════════════"
