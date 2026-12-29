#!/data/data/com.termux/files/usr/bin/bash
# Optional Bash prompt module for KDCN Theme-v1.
# This file is intended to be sourced by an interactive Bash shell.

# Avoid changing prompts in non-Bash shells or non-interactive sessions.
if [ -z "${BASH_VERSION:-}" ]; then
  return 0 2>/dev/null || exit 0
fi
case "$-" in
  *i*) ;;
  *) return 0 2>/dev/null || exit 0 ;;
esac

# Prompt customisation is opt-in. Existing prompts remain unchanged by default.
[ "${KDCN_THEME_PROMPT:-0}" = '1' ] || return 0

# Prevent repeated sourcing from applying additional prompt state.
if [ "${KDCN_THEME_PROMPT_APPLIED:-0}" = '1' ]; then
  return 0
fi

# Readable two-line prompt: user@host and working directory on line one,
# followed by the command input marker on line two.
PS1='\[\e[1;36m\]╭─[\u@\h]─[\w]\n\[\e[1;35m\]╰─»»» \[\e[0m\]'
KDCN_THEME_PROMPT_APPLIED=1
export KDCN_THEME_PROMPT_APPLIED
