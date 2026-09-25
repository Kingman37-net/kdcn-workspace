# =========================================================
# KDCN MASTER DEPLOY — ALL REPOS (PATH-SAFE VERSION)
# =========================================================

# --- Absolute command paths (immune to PATH corruption) ---
KDC_BIN="/data/data/com.termux/files/usr/bin"
KDC_GIT="$KDC_BIN/git"
KDC_WC="$KDC_BIN/wc"
KDC_TR="$KDC_BIN/tr"
KDC_BASENAME="$KDC_BIN/basename"
KDC_DATE="$KDC_BIN/date"

# --- Colors ---
_D_G="\e[1;32m"
_D_Y="\e[1;33m"
_D_R="\e[1;31m"
_D_C="\e[1;36m"
_D_M="\e[1;35m"
_D_N="\e[0m"

# --- PATH DEFENSE (reusable) ---
_kdc_fix_path() {
    export PATH="$KDC_BIN:$HOME/bin:/data/data/com.termux/files/usr/local/bin:/data/data/com.termux/files/home/KDCN37K/Tools/GoWorkspace/bin"
}

deploy-all() {
    _kdc_fix_path

    echo ""
    echo -e "${_D_C}╔══════════════════════════════════════════════╗${_D_N}"
    echo -e "${_D_C}║   🚀 KDCN MASTER DEPLOYMENT                  ║${_D_N}"
    echo -e "${_D_C}╚══════════════════════════════════════════════╝${_D_N}"
    echo ""

    local start_time=$($KDC_DATE +%s)
    local deployed=0
    local skipped=0
    local failed=0

    local repos=(
        "$HOME/KDCN37K"
        "$HOME/KDCN47K"
        "$HOME/kingman-site/kingman-digital-website"
        "$HOME/kingman-site/cto-website"
        "$HOME/kingman-site/KDCN-store"
        "$HOME/kingman-site/kdcn-internal-docs"
        "$HOME/kingman-site/kdcn-logo-kit"
        "$HOME/kingman-site/99-ARCHIVE-ORIGINALS"
    )

    for path in "${repos[@]}"; do
        _kdc_fix_path
        local name=$($KDC_BASENAME "$path")

        echo -e "${_D_M}─────────────────────────────────────────────${_D_N}"
        echo -e "${_D_C}📦 ${name}${_D_N}"
        echo -e "${_D_M}─────────────────────────────────────────────${_D_N}"

        if [ ! -d "$path/.git" ]; then
            echo -e "   ${_D_Y}⚠️  Not a git repo — skipping${_D_N}"
            ((failed++))
            echo ""
            continue
        fi

        cd "$path" 2>/dev/null || {
            echo -e "   ${_D_R}❌ cd failed${_D_N}"
            ((failed++))
            echo ""
            continue
        }

        _kdc_fix_path

        local branch=$($KDC_GIT branch --show-current 2>/dev/null)
        if [ -z "$branch" ]; then
            echo -e "   ${_D_Y}⚠️  Detached HEAD — skipping${_D_N}"
            ((failed++))
            echo ""
            continue
        fi

        echo -e "   Branch: ${_D_C}${branch}${_D_N}"

        if [ -z "$($KDC_GIT status --porcelain)" ]; then
            echo -e "   ${_D_Y}⏭️  No changes${_D_N}"
            ((skipped++))
            echo ""
            continue
        fi

        local change_count=$($KDC_GIT status --porcelain | $KDC_WC -l | $KDC_TR -d ' ')
        echo -e "   ${_D_Y}📝 ${change_count} file(s) changed${_D_N}"

        $KDC_GIT add . > /dev/null 2>&1
        $KDC_GIT commit -m "Auto-deploy: $($KDC_DATE '+%Y-%m-%d %H:%M')" > /dev/null 2>&1

        if ! $KDC_GIT pull --rebase origin "$branch" > /dev/null 2>&1; then
            echo -e "   ${_D_Y}⚠️  Pull had issues${_D_N}"
            $KDC_GIT rebase --abort 2>/dev/null
        fi

        if $KDC_GIT push origin "$branch" > /dev/null 2>&1; then
            echo -e "   ${_D_G}✅ Pushed to origin/${branch}${_D_N}"
            ((deployed++))
        else
            echo -e "   ${_D_R}❌ Push failed${_D_N}"
            ((failed++))
        fi
        echo ""
    done

    cd "$HOME"
    _kdc_fix_path

    local end_time=$($KDC_DATE +%s)
    local duration=$((end_time - start_time))

    echo -e "${_D_C}╔══════════════════════════════════════════════╗${_D_N}"
    echo -e "${_D_C}║   📊 DEPLOYMENT SUMMARY                      ║${_D_N}"
    echo -e "${_D_C}╚══════════════════════════════════════════════╝${_D_N}"
    echo -e "   ${_D_G}✅ Deployed:  ${deployed}${_D_N}"
    echo -e "   ${_D_Y}⏭️  Skipped:   ${skipped}${_D_N}"
    echo -e "   ${_D_R}❌ Failed:    ${failed}${_D_N}"
    echo -e "   ${_D_C}⏱️  Duration:  ${duration}s${_D_N}"
    echo ""
}

alias deploy='deploy-all'
alias kdcn-deploy='deploy-all'

# Status check without pushing
deploy-status() {
    _kdc_fix_path
    echo ""
    echo -e "${_D_C}═══ KDCN Repo Status ═══${_D_N}"

    local paths=(
        "$HOME/KDCN37K"
        "$HOME/KDCN47K"
        "$HOME/kingman-site/kingman-digital-website"
        "$HOME/kingman-site/cto-website"
        "$HOME/kingman-site/KDCN-store"
        "$HOME/kingman-site/kdcn-internal-docs"
        "$HOME/kingman-site/kdcn-logo-kit"
        "$HOME/kingman-site/99-ARCHIVE-ORIGINALS"
    )

    for path in "${paths[@]}"; do
        _kdc_fix_path
        if [ -d "$path/.git" ]; then
            cd "$path" 2>/dev/null
            _kdc_fix_path
            local branch=$($KDC_GIT branch --show-current 2>/dev/null)
            local changes=$($KDC_GIT status --porcelain 2>/dev/null | $KDC_WC -l | $KDC_TR -d ' ')
            local name=$($KDC_BASENAME "$path")
            printf "   %-32s [%s] %s change(s)\n" "$name" "$branch" "$changes"
            cd "$HOME"
        fi
    done
    echo ""
    _kdc_fix_path
}
