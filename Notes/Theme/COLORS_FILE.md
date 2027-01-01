 cat > "$COLORS_FILE" <<EOL
# Theme #$((idx + 1)):$name
background=$bg
foreground=$fg
cursor=$cur
EOL

  termux-reload-settings 2>/dev/null || true
  echo -e " ${G}[OK]${RST} #${W}$((idx + 1))${RST} ${C}${name}${RST} $(swatch "$bg") ${Y}${bg}${RST}"
}

apply_font_file() {
  local src="$1"
  local label="$2"

  if [ ! -f "$src" ]; then
    echo -e " ${R}[ERR]${RST} Font file not found."
    return 1
  fi

  futuristic_loader "Loading ${label}..."
  cp "$src" "$FONT_FILE"
  termux-reload-settings 2>/dev/null || true
  echo -e " ${G}[OK]${RST} Font: ${C}${label}${RST}"
  echo -e " ${Y}0123456789 ABCDEFG -> != === => {CODEX BD}${RST}"
}

background_color_menu() {
  local page=1
  local per_page=25
  local total=${#THEMES[@]}
  local max_page=$(( (total + per_page - 1) / per_page ))

  while true; do
    codex_ascii_banner
    local start=$(( (page - 1) * per_page ))
    local end=$(( start + per_page - 1 ))
    [ "$end" -ge "$total" ] && end=$(( total - 1 ))

    echo ""
    echo -e " ${Y}Colors $((start + 1))-$((end + 1))/${total} ${C}[Page ${page}/${max_page}]${RST}"
    echo -e " ${D}------------------------------------------${RST}"

    for ((i=start; i<=end; i++)); do
      IFS='|' read -r n1 b1 _ _ <<< "${THEMES[$i]}"
      printf " ${W}%3d)${RST} " "$((i + 1))"
      swatch "$b1"
      printf " %-18s ${C}%-7s${RST}\n" "$n1" "$b1"
    done

    echo -e " ${D}------------------------------------------${RST}"
    echo -e " ${G}[1-150]${RST} Set  ${Y}[N]${RST} Next  ${Y}[P]${RST} Prev  ${M}[R]${RST} Rand"
    echo -e " ${B}[H]${RST} HEX  ${C}[0]${RST} Back"
    echo ""
    read -rp "$(echo -e " $(in_script_prompt)")" choice

    case "${choice,,}" in
      n) page=$(( page < max_page ? page + 1 : 1 )) ;;
      p) page=$(( page > 1 ? page - 1 : max_page )) ;;
      r)
        apply_theme "$(( RANDOM % total ))"
        read -rp " Press Enter..."
        ;;
      h)
        read -rp " Enter HEX (#FF0000): " hex
        hex="${hex#\#}"
        if [[ "$hex" =~ ^[0-9A-Fa-f]{6}$ ]]; then
          futuristic_loader "Applying #${hex^^}..."
