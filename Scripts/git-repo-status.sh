#!/data/data/com.termux/files/usr/bin/bash

set -u

REPOS=(
  "$HOME/kingman-site/KDCN-platform"
  "$HOME/kingman-site/CTO-HUB-WEB"
  "$HOME/kingman-site/KDCN-web"
  "$HOME/kingman-site/KDCN-store"
  "$HOME/kingman-site/KDCN-logo-kit"
  "$HOME/kingman-site/KDCN-internal-docs"
  "$HOME/kingman-site/KDCN-Digital-Platform"
  "$HOME/kingman-site/KDCN-EDGE"
  "$HOME/kingman-site/KDCN-DIGITAL-SYSTEM"
  "$HOME/kingman-site/99-ARCHIVE-ORIGINALS"
  "$HOME/kingman-site/KDCN-ENGINEERING-ECOSYSTEM"
  "$HOME/kingman-site/KDCN-AI-INFO"
  "$HOME/KDCN"
  "$HOME/KDCN37K"
  "$HOME/KDCN47K"
)

for repo in "${REPOS[@]}"; do
  echo "═══════════════════════════════════"
  echo "📦 $(basename "$repo")"
  echo "═══════════════════════════════════"

  if [ ! -d "$repo" ]; then
    echo "⚠️  Directory not found"
    echo ""
    continue
  fi

  if git -C "$repo" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "Branch: $(git -C "$repo" branch --show-current)"
    echo "Remote: $(git -C "$repo" remote get-url origin 2>/dev/null || echo 'none')"
    echo ""
    git -C "$repo" status --short
    echo ""
  else
    echo "⚠️  Not a Git repository"
    echo ""
  fi
done
