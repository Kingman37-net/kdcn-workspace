#!/data/data/com.termux/files/usr/bin/bash

IMAGE="${IMAGE_FILE:-}"

if [[ -n "$IMAGE" && -f "$IMAGE" ]] && command -v chafa >/dev/null 2>&1; then
    echo
    chafa --colors full --symbols block --size 48x16 "$IMAGE"
    echo
    exit 0
fi

# Safe fallback when image or renderer is unavailable.
bash "$THEME_ROOT/engine/ascii-engine.sh"
