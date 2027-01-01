# --- Strictly Isolated Banner & Shell Functions ---
is_startup_call() {
    local arg
    for arg in "$@"; do
        if [ "$arg" = "--startup" ]; then
            return 0
        fi
    done
    return 1
}

ensure_banner_script_installed() {
    local src_script
    src_script="$(realpath "$0" 2>/dev/null || echo "$0")"
    if [ -f "$src_script" ] && [ "$src_script" != "$BANNER_PATH" ]; then
        cp -f "$src_script" "$BANNER_PATH"
    fi
    chmod +x "$BANNER_PATH" 2>/dev/null
}

clean_banner_only_from_bashrc() {
    if [ -f "$HOME/.bashrc" ]; then
        sed -i "/$MARKER_BANNER_START/,/$MARKER_BANNER_END/d" "$HOME/.bashrc"
        sed -i "/$LEGACY_MARKER_START/,/$LEGACY_MARKER_END/d" "$HOME/.bashrc"
    fi
}

clean_shell_only_from_bashrc() {
    if [ -f "$HOME/.bashrc" ]; then
        sed -i "/$MARKER_SHELL_START/,/$MARKER_SHELL_END/d" "$HOME/.bashrc"
        sed -i "/$LEGACY_MARKER_START/,/$LEGACY_MARKER_END/d" "$HOME/.bashrc"
    fi
}

