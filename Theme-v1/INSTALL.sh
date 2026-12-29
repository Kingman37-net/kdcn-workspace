#!/data/data/com.termux/files/usr/bin/bash
# KDCN Theme-v1 — safe, reversible shell integration installer.
set -Eeuo pipefail

PROJECT_DIR="$(CDPATH= cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
START_MARKER='# >>> KDCN THEME-V1 START >>>'
END_MARKER='# <<< KDCN THEME-V1 END <<<'

fail() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
note() { printf 'INFO: %s\n' "$*"; }

[[ -n "${HOME:-}" && -d "$HOME" ]] || fail 'HOME is not set to a valid directory.'
command -v awk >/dev/null 2>&1 || fail 'awk is required but was not found.'
command -v date >/dev/null 2>&1 || fail 'date is required but was not found.'

required_files=(
  README.md
  UNINSTALL.sh
  banner.sh
  colors.sh
  dashboard.sh
  prompt.sh
  kdcn-theme.sh
  config/theme.conf
  documentation/CONFIGURATION.md
  documentation/INSTALLATION.md
  documentation/TECHNICAL-GUIDE.md
  engine/ascii-engine.sh
  engine/image-engine.sh
  engine/system-info.sh
)
missing=()
for rel_path in "${required_files[@]}"; do
  [[ -f "$PROJECT_DIR/$rel_path" ]] || missing+=("$rel_path")
done
if ((${#missing[@]})); then
  printf 'ERROR: The following required project files are missing:\n' >&2
  printf '  - %s\n' "${missing[@]}" >&2
  exit 1
fi

# Prepare the conventional Termux font directory, but do not alter font files.
mkdir -p "$HOME/.termux/fonts"

# Make project shell scripts executable without changing their contents.
while IFS= read -r -d '' script; do
  chmod u+x "$script"
done < <(find "$PROJECT_DIR" -type f -name '*.sh' -print0)

shell_name="${SHELL##*/}"
if [[ "$shell_name" == 'zsh' ]]; then
  RC_FILE="$HOME/.zshrc"
else
  RC_FILE="$HOME/.bashrc"
fi

# Create the startup file when it does not exist, then work in the same directory
# so the final replacement is atomic on the same filesystem.
mkdir -p "$(dirname -- "$RC_FILE")"
[[ -e "$RC_FILE" ]] || : > "$RC_FILE"
TMP_FILE="$(mktemp "${RC_FILE}.kdcn.XXXXXX")"
TMP_NEW="${TMP_FILE}.new"
cleanup() { rm -f "${TMP_FILE:-}" "${TMP_NEW:-}"; }
trap cleanup EXIT

# Remove a previous KDCN block before inserting the current one. An unbalanced
# marker pair is treated as an error rather than risking unrelated RC content.
if ! awk -v start="$START_MARKER" -v end="$END_MARKER" '
  $0 == start { if (inside) { bad=1; exit 2 } inside=1; next }
  $0 == end   { if (!inside) { bad=1; exit 3 } inside=0; next }
  !inside { print }
  END { if (inside || bad) exit 4 }
' "$RC_FILE" > "$TMP_FILE"; then
  fail "Unbalanced KDCN integration markers found in $RC_FILE. No changes were made."
fi

{
  cat "$TMP_FILE"
  printf '\n%s\n' "$START_MARKER"
  # The normal Termux home path contains no shell quoting characters.
  printf 'export KDCN_THEME_HOME="%s"\n' "$PROJECT_DIR"
  cat <<'BLOCK'
# Optional: set KDCN_THEME_PROMPT=1 above this block to activate the custom Bash prompt.
if [ -n "${KDCN_THEME_HOME:-}" ] && [ -r "$KDCN_THEME_HOME/prompt.sh" ]; then
  . "$KDCN_THEME_HOME/prompt.sh"
fi
BLOCK
  printf '%s\n' "$END_MARKER"
} > "$TMP_NEW"

backup_file="${RC_FILE}.bak.$(date +%Y%m%d-%H%M%S)"
cp -p "$RC_FILE" "$backup_file"
mv "$TMP_NEW" "$RC_FILE"

note "Project validated at: $PROJECT_DIR"
note "Shell integration installed in: $RC_FILE"
note "Backup created at: $backup_file"
note 'No Termux font, colour, or banner-state files were overwritten.'
note 'Restart the shell or source the startup file to load the integration.'
note 'The custom prompt remains disabled unless KDCN_THEME_PROMPT=1 is set.'
