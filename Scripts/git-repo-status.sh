#!/data/data/com.termux/files/usr/bin/bash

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
  "$HOME/kingman-site/KDCN-UAI"
  "$HOME/kingman-site/KDCN-APK"
  "$HOME/kingman-site/KDCN-AI-INFO"
  "$HOME/KDCN"
  "$HOME/KDCN-RM"
  "$HOME/KDCN37K"
  "$HOME/KDCN47K"
)

for repo in "${REPOS[@]}"; do
  printf '\n========================================\n'
  printf 'REPOSITORY: %s\n' "$(basename "$repo")"
  printf '========================================\n'

  if [[ ! -d "$repo" ]]; then
    printf 'Directory not found\n'
    continue
  fi

  if ! git -C "$repo" rev-parse --git-dir >/dev/null 2>&1; then
    printf 'Not a Git repository\n'
    continue
  fi

  remotes=$(git -C "$repo" remote -v 2>/dev/null)

  if [[ -n "$remotes" ]]; then
    printf '%s\n' "$remotes"
  else
    printf 'No Git remotes configured\n'
  fi
done
