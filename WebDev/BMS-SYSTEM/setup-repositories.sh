#!/data/data/com.termux/files/usr/bin/bash

set -e

BASE="$HOME/KDCN37K/WebDev/BMS-REPOSITORY-PACK/BMS-CHAMA-GitHub-Repository-Pack"

ORG="BODMAS-CHAMAA-DIGITAL-SYSTEM"

REPOS=(
    BMS-PUBLIC-SITE
    BMS-MEMBERS-PORTAL
    BMS-ADMIN-PORTAL
    BMS-API-SERVICE
    BMS-HOOK-SERVICE
    BMS-CLIENTS-PORTAL
    BMS-CDN-ASSETS
    BMS-DATABASE
)

for REPO in "${REPOS[@]}"; do

    echo
    echo "======================================"
    echo " Initialising $REPO"
    echo "======================================"

    cd "$BASE/$REPO"

    git init -b main

    git add -A

    git commit -m "Initialise $REPO repository"

    git remote add origin \
    "git@github.com:$ORG/$REPO.git"

    git push -u origin main

    echo "[SUCCESS] $REPO uploaded."

done

echo
echo "======================================"
echo " ALL EIGHT REPOSITORIES PROCESSED"
echo "======================================"
