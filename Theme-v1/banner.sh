#!/data/data/com.termux/files/usr/bin/bash

THEME_ROOT="$HOME/KDCN37K/Theme-v1"

source "$THEME_ROOT/config/theme.conf"
source "$THEME_ROOT/colors.sh"

clear

printf "\n"

if [[ "$RENDER_MODE" == "ascii" ]]; then
    bash "$THEME_ROOT/engine/ascii-engine.sh"
else
    bash "$THEME_ROOT/engine/image-engine.sh"
fi

if [[ "$SHOW_BRANDING" == "true" ]]; then
    printf "\n"
    printf "${TITLE}KINGMAN DIGITAL CYBER NETWORK${RESET}\n"
    printf "${MUTED}ADVANCED CYBERSECURITY TERMINAL${RESET}\n"
    printf "${BRIGHT_GREEN}KDCN37K THEME V1.0.0${RESET}\n"
fi

if [[ "$SHOW_SYSTEM_INFO" == "true" ]]; then
    bash "$THEME_ROOT/engine/system-info.sh"
fi

printf "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"
printf "${SUCCESS}KDCN37K WORKSPACE INITIALIZED ✓${RESET}\n"
printf "${CYAN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"

printf "\n"
