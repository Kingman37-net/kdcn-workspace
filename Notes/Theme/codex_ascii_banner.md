LOGO
            ;;
    esac
    printf "${NC}\n"
}

futuristic_loader() {
  local label="$1"
  local frames=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")
  local width=20

  echo ""
  for ((step=0; step<=width; step++)); do
    local pct=$(( step * 100 / width ))
    local filled=""
    local empty=""
    local f_char="${frames[$((step % ${#frames[@]}))]}"

    for ((k=0; k<step; k++)); do filled+="█"; done
    for ((k=step; k<width; k++)); do empty+="░"; done

    printf "\r ${C}%s${RST}${M}[${C}%s${D}%s${M}]${RST} ${G}%3d%%${RST} ${W}%s${RST}" \
      "$f_char" "$filled" "$empty" "$pct" "$label"
    sleep 0.02
  done
  echo ""
}

codex_ascii_banner() {
  clear
  echo -e "${C}==========================================${RST}"
  echo -e "${C} ██████╗  ██████╗  ██████╗  ███████╗ ██╗  ██╗${RST}"
  echo -e "${C}██╔════╝ ██╔═══██╗ ██╔══██╗ ██╔════╝ ╚██╗██╔╝${RST}"
  echo -e "${C}██║      ██║   ██║ ██║  ██║ █████╗    ╚███╔╝ ${RST}"
  echo -e "${C}██║      ██║   ██║ ██║  ██║ ██╔══╝    ██╔██╗ ${RST}"
  echo -e "${C}╚██████╗ ╚██████╔╝ ██████╔╝ ███████╗ ██╔╝ ██╗${RST}"
  echo -e "${C} ╚═════╝  ╚═════╝  ╚═════╝  ╚══════╝ ╚═╝  ╚═╝${RST}"
  echo -e "${M}        ██████╗  ██████╗ ${RST}"
  echo -e "${M}        ██╔══██╗ ██╔══██╗${RST}"
  echo -e "${M}        ██████╔╝ ██║  ██║${RST}"
  echo -e "${M}        ██╔══██╗ ██║  ██║${RST}"
  echo -e "${M}        ██████╔╝ ██████╔╝${RST}"
  echo -e "${M}        ╚═════╝  ╚═════╝ ${RST}"
  echo -e "${C}==========================================${RST}"
  echo -e "${Y}     [ CODEX BD // TERMUX-STYLE STUDIO ]${RST}"
  echo -e "${W}      Dev : ${G}Khokon Talukdar${RST}"
  echo -e "${C}==========================================${RST}"
}

in_script_prompt() {
  local short_dir="${PWD/#$HOME/~}"
  printf "${C}[TERMUX-STYLE]${RST}${G}%s${RST}${W}> ${RST}" "$short_dir"
}

hex_to_rgb() {
  local h="${1#\#}"
  r=$((16#${h:0:2}))
  g=$((16#${h:2:2}))
  b=$((16#${h:4:2}))
}

swatch() {
  local r g b
  hex_to_rgb "$1"
  printf "\033[48;2;%d;%d;%dm  \033[0m" "$r" "$g" "$b"
}

apply_theme() {
  local idx="$1"
  local entry="${THEMES[$idx]}"
  IFS='|' read -r name bg fg cur <<< "$entry"

  futuristic_loader "Applying ${name}..."
