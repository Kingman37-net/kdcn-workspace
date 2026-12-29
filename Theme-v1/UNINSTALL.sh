#!/data/data/com.termux/files/usr/bin/bash
# KDCN Theme-v1 — remove only the shell startup block created by INSTALL.sh.
set -Eeuo pipefail

START_MARKER='# >>> KDCN THEME-V1 START >>>'
END_MARKER='# <<< KDCN THEME-V1 END <<<'

fail() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
note() { printf 'INFO: %s\n' "$*"; }

[[ -n "${HOME:-}" && -d "$HOME" ]] || fail 'HOME is not set to a valid directory.'
shell_name="${SHELL##*/}"
if [[ "$shell_name" == 'zsh' ]]; then
  RC_FILE="$HOME/.zshrc"
else
  RC_FILE="$HOME/.bashrc"
fi

if [[ ! -f "$RC_FILE" ]]; then
  note "No startup file found at $RC_FILE. Nothing to remove."
  exit 0
fi

if ! grep -Fq -- "$START_MARKER" "$RC_FILE"; then
  note "No KDCN Theme-v1 integration block found in $RC_FILE. Nothing to remove."
  exit 0
fi

TMP_FILE="$(mktemp "${RC_FILE}.kdcn-remove.XXXXXX")"
cleanup() { rm -f "${TMP_FILE:-}"; }
trap cleanup EXIT

if ! awk -v start="$START_MARKER" -v end="$END_MARKER" '
  $0 == start { if (inside) { bad=1; exit 2 } inside=1; next }
  $0 == end   { if (!inside) { bad=1; exit 3 } inside=0; next }
  !inside { print }
  END { if (inside || bad) exit 4 }
' "$RC_FILE" > "$TMP_FILE"; then
  fail "Unbalanced KDCN integration markers found in $RC_FILE. The file was left unchanged."
fi

backup_file="${RC_FILE}.bak.$(date +%Y%m%d-%H%M%S)"
cp -p "$RC_FILE" "$backup_file"
mv "$TMP_FILE" "$RC_FILE"

note "KDCN Theme-v1 shell integration removed from: $RC_FILE"
note "Backup created at: $backup_file"
note 'Project files, fonts, Termux colours, and banner-selection state were left untouched.'
