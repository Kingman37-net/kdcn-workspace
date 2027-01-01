# Sets ONLY the banner block in ~/.bashrc without touching PS1 or shell prompt
set_banner_only() {
    printf "\n${YELLOW}  --- Select a Banner (1 - 11) ---${NC}\n"
    printf "${CYAN}   [1] Banner 1 (Default)    [7] Banner 7${NC}\n"
    printf "${CYAN}   [2] Banner 2              [8] Banner 8${NC}\n"
    printf "${CYAN}   [3] Banner 3              [9] Banner 9${NC}\n"
    printf "${CYAN}   [4] Banner 4             [10] Banner 10${NC}\n"
    printf "${CYAN}   [5] Banner 5             [11] Banner 11${NC}\n"
    printf "${CYAN}   [6] Banner 6${NC}\n"
    printf "${YELLOW}  Choose banner (1-11, default 1): ${NC}"
    read -r banner_choice
    case "$banner_choice" in
        1|2|3|4|5|6|7|8|9|10|11) selected_banner="$banner_choice" ;;
        *) selected_banner="1" ;;
    esac

    print_banner_by_id "$selected_banner"
    printf "${YELLOW}  Save ONLY Banner %s? (y/n): ${NC}" "$selected_banner"
    read -r confirm_b
    case "$confirm_b" in
        y|Y)
            ensure_banner_script_installed
            printf "%s\n" "$selected_banner" > "$ACTIVE_BANNER_FILE"
            printf "1\n" > "$BANNER_ENABLED_FILE"
            touch "$HOME/.bashrc"
            clean_banner_only_from_bashrc

