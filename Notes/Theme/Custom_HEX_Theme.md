# Custom HEX Theme
background=#${hex^^}
foreground=#FFFFFF
cursor=#FACC15
EOL
          termux-reload-settings 2>/dev/null || true
          echo -e " ${G}[OK]${RST} ${Y}#${hex^^}${RST} $(swatch "#${hex^^}")"
        else
          echo -e " ${R}[ERR]${RST} Invalid HEX."
        fi
        read -rp " Press Enter..."
        ;;
      0|b|back) return ;;
      *)
        if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le "$total" ]; then
          apply_theme $((choice - 1))
        else
          echo -e " ${R}[ERR]${RST} Invalid option."
        fi
        read -rp " Press Enter..."
        ;;
    esac
  done
}

stylish_font_menu() {
  local page=1
  local per_page=20
  local total=${#FONTS[@]}
  local max_page=$(( (total + per_page - 1) / per_page ))

  while true; do
    codex_ascii_banner
    local start=$(( (page - 1) * per_page ))
    local end=$(( start + per_page - 1 ))
    [ "$end" -ge "$total" ] && end=$(( total - 1 ))

    echo ""
    echo -e " ${Y}Fonts $((start + 1))-$((end + 1))/${total} ${C}[Page ${page}/${max_page}]${RST}"
    echo -e " ${D}------------------------------------------${RST}"

    for ((i=start; i<=end; i++)); do
      IFS='|' read -r fname _ <<< "${FONTS[$i]}"
      safe_name="${fname// /_}"
      safe_name="${safe_name//[^A-Za-z0-9_]/}"
      cached="$FONTS_DIR/${safe_name}.ttf"
      status="${D}[DL]${RST}"
      [ -f "$cached" ] && status="${G}[SAVED]${RST}"
      printf " ${W}%3d)${RST} %-22s %b\n" "$((i + 1))" "$fname" "$status"
    done

    echo -e " ${D}------------------------------------------${RST}"
    echo -e " ${G}[1-${total}]${RST} Set  ${Y}[N]${RST} Next  ${Y}[P]${RST} Prev  ${B}[L]${RST} Local"
    echo -e " ${M}[D]${RST} Default  ${C}[0]${RST} Back"
    echo ""
    read -rp "$(echo -e " $(in_script_prompt)")" choice

    case "${choice,,}" in
      n) page=$(( page < max_page ? page + 1 : 1 )) ;;
      p) page=$(( page > 1 ? page - 1 : max_page )) ;;
      l)
        read -rp " Enter path to .ttf file: " lpath
        if [ -f "$lpath" ]; then
          apply_font_file "$lpath" "$(basename "$lpath")"
        else
          echo -e " ${R}[ERR]${RST} File not found."
        fi
        read -rp " Press Enter..."
        ;;
      d)
        rm -f "$FONT_FILE"
        termux-reload-settings 2>/dev/null || true
        echo -e " ${G}[OK]${RST} Restored default Termux font."
        read -rp " Press Enter..."
        ;;
      0|b|back) return ;;
      *)
        if [[ "$choice" =~ ^[0-9]+$ ]] && [ "$choice" -ge 1 ] && [ "$choice" -le "$total" ]; then
          local idx=$((choice - 1))
          IFS='|' read -r fname furl <<< "${FONTS[$idx]}"
          safe_name="${fname// /_}"
          safe_name="${safe_name//[^A-Za-z0-9_]/}"
          cached="$FONTS_DIR/${safe_name}.ttf"
          if [ ! -f "$cached" ]; then
            if command -v curl >/dev/null 2>&1; then
              futuristic_loader "Downloading ${fname}..."
              curl -fsSL "$furl" -o "$cached" || rm -f "$cached"
            else
              echo -e " ${R}[ERR]${RST} curl not installed. Run: pkg install curl"
              read -rp " Press Enter..."
              continue
            fi
          fi
          if [ -f "$cached" ]; then
            apply_font_file "$cached" "$fname"
          else
            echo -e " ${R}[ERR]${RST} Failed to download ${fname}."
          fi
        else
          echo -e " ${R}[ERR]${RST} Invalid option."
        fi
        read -rp " Press Enter..."
        ;;
    esac
  done
}
