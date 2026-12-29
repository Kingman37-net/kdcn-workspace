#!/data/data/com.termux/files/usr/bin/bash

source "$THEME_ROOT/colors.sh"

printf "\n"
printf "${MAGENTA}User:${RESET}       ${BRIGHT_YELLOW}%s${RESET}\n" "$USER_NAME"
printf "${MAGENTA}Workspace:${RESET}  ${BRIGHT_YELLOW}%s${RESET}\n" "$WORKSPACE"
printf "${MAGENTA}Device:${RESET}     ${BRIGHT_YELLOW}%s${RESET}\n" "$(uname -m)"
printf "${MAGENTA}Shell:${RESET}      ${BRIGHT_YELLOW}%s${RESET}\n" "${SHELL##*/}"

printf "\n"
printf "${WHITE}Date:${RESET} %s\n" "$(date '+%A, %B %d, %Y')"
printf "${BRIGHT_RED}Time:${RESET} %s\n" "$(date '+%I:%M %p')"

printf "\n"
printf "${CYAN}Storage:${RESET} %s\n" "$(df -h "$HOME" | awk 'NR==2 {print $4 " available"}')"

printf "\n"
