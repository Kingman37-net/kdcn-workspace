 cat << EOF >> "$HOME/.bashrc"

$MARKER_BANNER_START
if [ -f "$BANNER_PATH" ] && [ -f "$BANNER_ENABLED_FILE" ]; then
    bash "$BANNER_PATH" --startup
fi
$MARKER_BANNER_END
EOF
            printf "${GREEN}  [✓] Only Banner %s set! Shell prompt was NOT changed.${NC}\n\n" "$selected_banner"
            cd "$HOME" || exit 0
            exec bash -l
            ;;
        *)
            printf "${RED}  [!] Banner setup cancelled. Nothing changed.${NC}\n\n"
            exit 0
            ;;
    esac
}

# Sets ONLY the custom shell prompt block in ~/.bashrc without touching banner
set_custom_shell_prompt() {
    printf "\n${YELLOW}  --- Set Custom Shell Prompt ---${NC}\n"
    printf "${CYAN}  Enter username for 'user㉿kdcn37k' (leave blank for 'user'): ${NC}"
    read -r custom_user
    [ -z "$custom_user" ] && custom_user="user"

    printf "${YELLOW}  Save ONLY custom shell prompt '%s㉿kdcn37k'? (y/n): ${NC}" "$custom_user"
    read -r confirm_s
    case "$confirm_s" in
        y|Y)
            ensure_banner_script_installed
            touch "$HOME/.bashrc"
            clean_shell_only_from_bashrc

            cat << EOF >> "$HOME/.bashrc"

$MARKER_SHELL_START
export PS1="\[\033[1;34m\]┌──(\[\033[1;31m\]${custom_user}\[\033[1;32m\]㉿\[\033[1;36m\]kdcn37k\[\033[1;34m\])-[\[\033[1;33m\]\A\[\033[1;34m\]]-[\[\033[1;37m\]\w\[\033[1;34m\]]\n\[\033[1;34m\]└─\[\033[1;31m\]# \[\033[0m\]"
$MARKER_SHELL_END
EOF
            printf "${GREEN}  [✓] Only shell prompt '%s㉿kdcn37k' set! Banner was NOT changed.${NC}\n\n" "$custom_user"
            cd "$HOME" || exit 0
            exec bash -l
            ;;
        *)
            printf "${RED}  [!] Shell prompt setup cancelled. Nothing changed.${NC}\n\n"
            exit 0
            ;;
    esac
}

remove_all_customizations() {
    printf "\n${RED}  ============================================================${NC}\n"
    printf "${RED}  Remove Banner, Shell Prompt, Colors & Font? (y/n): ${NC}"
    read -r confirm_all
    case "$confirm_all" in
        y|Y)
            clean_banner_only_from_bashrc
            clean_shell_only_from_bashrc
            rm -f "$ACTIVE_BANNER_FILE" "$BANNER_ENABLED_FILE" "$COLORS_FILE" "$FONT_FILE" "$HOME/.hushlogin"
            unset PROMPT_COMMAND
            export PS1='\033[1;32m\u@\h\033[0m:\033[1;34m\w\033[0m\$ '
            termux-reload-settings 2>/dev/null || true
            printf "${GREEN}  [✓] Removed: Banner, Shell Prompt, Colors & Font!${NC}\n\n"
            cd "$HOME" || exit 0
            exec bash -l
            ;;
        *)
            printf "${YELLOW}  [!] Remove All cancelled.${NC}\n\n"
            ;;
    esac
}

if is_startup_call "$@"; then
    if [ ! -f "$BANNER_ENABLED_FILE" ]; then
        exit 0
    fi
    saved_id="1"
    if [ -f "$ACTIVE_BANNER_FILE" ]; then
        saved_id="$(tr -d '[:space:]' < "$ACTIVE_BANNER_FILE" 2>/dev/null)"
    fi
    case "$saved_id" in
        1|2|3|4|5|6|7|8|9|10|11) ;;
        *) saved_id="1" ;;
    esac
    print_banner_by_id "$saved_id"
    exit 0
fi

print_banner_by_id "1"
printf "${YELLOW}  ⚡ %s${NC}\n" "$SUBTITLE"
printf "${GREEN}  ============================================================${NC}\n"
printf "${WHITE}  👑 Developer : ${GREEN}Khokon Talukdar${NC}\n"
printf "${WHITE}  🌐 Facebook  : ${CYAN}https://www.facebook.com/Khokon.talukder.2026${NC}\n"
printf "${WHITE}  🐙 GitHub    : ${GREEN}https://github.com/Kingman37-net${NC}\n"
printf "${WHITE}  ✈️  Telegram  : ${PURPLE}@d3v1lj0k3r${NC}\n"
printf "${GREEN}  ------------------------------------------------------------${NC}\n"
printf "${WHITE}  User         : ${CYAN}%s${NC}\n" "$(whoami)"
printf "${WHITE}  Date & Time  : ${CYAN}%s${NC}\n" "$(date '+%a, %d %b %Y | %I:%M %p')"
printf "${GREEN}  ============================================================${NC}\n"
echo ""

printf "${CYAN}   [1] Banner            ${GRAY}--> ${WHITE}11 ASCII Banners${NC}\n"
printf "${GREEN}   [2] Shell Prompt      ${GRAY}--> ${WHITE}Custom user㉿kdcn37k${NC}\n"
printf "${BLUE}   [3] Background Color  ${GRAY}--> ${WHITE}150 Themes + HEX${NC}\n"
printf "${PURPLE}   [4] Font              ${GRAY}--> ${WHITE}105 Fonts + Local TTF${NC}\n"
printf "${RED}   [5] Remove All        ${GRAY}--> ${WHITE}Banner, Shell, Color & Font${NC}\n"
printf "${GRAY}   [0] Exit              ${GRAY}--> ${WHITE}Close Menu${NC}\n"
echo ""
printf "${YELLOW}  Select an option [1-5 / 0]: ${NC}"
read -r menu_opt

case "$menu_opt" in
    1) set_banner_only ;;
    2) set_custom_shell_prompt ;;
    3) background_color_menu ;;
    4) stylish_font_menu ;;
    5) remove_all_customizations ;;
    0)
        printf "${GRAY}  [!] Exiting...${NC}\n\n"
        exit 0
        ;;
    *)
        printf "${YELLOW}  [!] Invalid option! Choose 1-5 or 0.${NC}\n\n"
        exit 1
        ;;
esac