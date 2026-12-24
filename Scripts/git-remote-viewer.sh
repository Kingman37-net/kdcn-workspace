#!/data/data/com.termux/files/usr/bin/bash

# ============================================================
# GRV - Git Remote Viewer
# Purpose: Inspect Git remote URLs across repositories.
# Author: KINGMAN
# Version: 1.0.0
# Mode: Read-only
# ============================================================

set -u

VERSION="1.0.0"
ROOT="${1:-.}"
RECURSIVE=0

if [[ "${1:-}" == "-r" ]]; then
    RECURSIVE=1
    ROOT="${2:-.}"
fi

if [[ "${ROOT}" == "-h" || "${ROOT}" == "--help" ]]; then
    echo "GRV - Git Remote Viewer v${VERSION}"
    echo
    echo "Usage:"
    echo "  GRV                 Inspect current repository"
    echo "  GRV /path           Inspect repository or immediate children"
    echo "  GRV -r /path        Recursively discover repositories"
    echo "  GRV --help          Display help"
    exit 0
fi

if [[ ! -d "$ROOT" ]]; then
    echo "[ERROR] Directory does not exist: $ROOT"
    exit 1
fi

ROOT="$(cd "$ROOT" && pwd -P)"

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
RED='\033[0;31m'
RESET='\033[0m'

if [[ ! -t 1 ]]; then
    CYAN=''
    GREEN=''
    YELLOW=''
    RED=''
    RESET=''
fi

TOTAL=0
WITH_REMOTES=0
WITHOUT_REMOTES=0

print_repository() {
    local repo="$1"
    local branch
    local remote
    local fetch_url
    local push_url
    local remote_count=0

    if ! git -C "$repo" rev-parse --git-dir >/dev/null 2>&1; then
        return
    fi

    ((TOTAL+=1))

    branch=$(git -C "$repo" branch --show-current 2>/dev/null)
    [[ -n "$branch" ]] || branch="DETACHED / UNKNOWN"

    echo
    echo -e "${CYAN}============================================================${RESET}"
    echo -e "${GREEN}REPOSITORY:${RESET} ${repo}"
    echo -e "${GREEN}BRANCH:    ${RESET} ${branch}"
    echo -e "${CYAN}------------------------------------------------------------${RESET}"

    while IFS= read -r remote; do
        [[ -n "$remote" ]] || continue

        ((remote_count+=1))

        fetch_url=$(git -C "$repo" remote get-url --all "$remote" 2>/dev/null || true)
        push_url=$(git -C "$repo" remote get-url --push --all "$remote" 2>/dev/null || true)

        echo -e "${YELLOW}REMOTE: ${remote}${RESET}"
        echo "  FETCH:"
        if [[ -n "$fetch_url" ]]; then
            while IFS= read -r url; do
                echo "    $url"
            done <<< "$fetch_url"
        else
            echo "    NOT CONFIGURED"
        fi

        echo "  PUSH:"
        if [[ -n "$push_url" ]]; then
            while IFS= read -r url; do
                echo "    $url"
            done <<< "$push_url"
        else
            echo "    NOT CONFIGURED"
        fi

    done < <(git -C "$repo" remote)

    if (( remote_count > 0 )); then
        ((WITH_REMOTES+=1))
        echo -e "${GREEN}STATUS: REMOTES CONFIGURED${RESET}"
    else
        ((WITHOUT_REMOTES+=1))
        echo -e "${RED}STATUS: NO REMOTES CONFIGURED${RESET}"
    fi
}

echo
echo -e "${CYAN}============================================================${RESET}"
echo "              GRV - GIT REMOTE VIEWER"
echo "                   VERSION ${VERSION}"
echo -e "${CYAN}============================================================${RESET}"
echo "SCAN ROOT: $ROOT"
echo "SCAN MODE: $([[ $RECURSIVE -eq 1 ]] && echo RECURSIVE || echo IMMEDIATE)"
echo "OPERATION: READ-ONLY"
echo

if git -C "$ROOT" rev-parse --git-dir >/dev/null 2>&1; then
    print_repository "$ROOT"

elif (( RECURSIVE == 1 )); then
    while IFS= read -r gitdir; do
        repo="${gitdir%/.git}"
        [[ "$repo" == "$ROOT" ]] && continue
        print_repository "$repo"
    done < <(
        find "$ROOT" -mindepth 2 \
            \( -type d -o -type f \) -name .git -prune -print 2>/dev/null |
        sort
    )

else
    while IFS= read -r directory; do
        print_repository "$directory"
    done < <(
        find "$ROOT" -mindepth 1 -maxdepth 1 -type d -print | sort
    )
fi

echo
echo -e "${CYAN}============================================================${RESET}"
echo "                  GRV SUMMARY"
echo -e "${CYAN}============================================================${RESET}"
echo "TOTAL REPOSITORIES: $TOTAL"
echo -e "${GREEN}WITH REMOTES:       $WITH_REMOTES${RESET}"
echo -e "${RED}WITHOUT REMOTES:    $WITHOUT_REMOTES${RESET}"
echo -e "${CYAN}============================================================${RESET}"
echo
