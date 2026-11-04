#!/data/data/com.termux/files/usr/bin/bash

set -u

BASE="$HOME/KDCN37K/WebDev/BMS-SYSTEM"

REPOS=(
    BMS-PUBLIC-SITE
    BMS-MEMBERS-PORTAL
    BMS-ADMIN-PORTAL
    BMS-API-SERVICE
    BMS-HOOK-SERVICE
    BMS-CLIENTS-PORTAL
    BMS-CDN-ASSETS
    BMS-DATABASE
    BMS-CDIF
)

FAILED=0

for REPO in "${REPOS[@]}"; do
    DIR="$BASE/$REPO"

    echo
    echo "========== $REPO =========="

    if [ ! -d "$DIR/.git" ]; then
        echo "[ERROR] Git repository not found"
        FAILED=1
        continue
    fi

    if ! git -C "$DIR" rev-parse --verify HEAD >/dev/null 2>&1; then
        echo "[ERROR] HEAD is not valid"
        FAILED=1
        continue
    fi

    git -C "$DIR" rev-parse --show-toplevel
    git -C "$DIR" log -1 --format='Commit: %h %s'
    git -C "$DIR" status --short --branch
done

echo
if [ "$FAILED" -eq 0 ]; then
    echo "All nine existing repositories verified."
else
    echo "Repository verification found errors."
    exit 1
fi

echo "No repositories were initialized, modified, committed or pushed."
