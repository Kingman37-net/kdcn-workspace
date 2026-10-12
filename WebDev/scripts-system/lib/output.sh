# KDCN — Shared output helpers
# Sourced by all scripts-system scripts.

if [[ -t 1 ]]; then
  G=$'\033[32m'; R=$'\033[31m'; Y=$'\033[33m'
  D=$'\033[2m'; N=$'\033[0m'
else
  G=""; R=""; Y=""; D=""; N=""
fi

hr() {
  echo "════════════════════════════════════════════════════════════════"
}

title() {
  echo ""
  hr
  printf "  %s\n" "$1"
  hr
  echo ""
}

section() {
  printf "\n${D}── %s ──${N}\n" "$1"
}

# Returns HTTP code from curl. curl itself prints "000" for failed connections.
# No `|| echo` fallback — that would produce "000000".
check_url() {
  local url="$1"
  local code
  code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$url" 2>/dev/null)
  code="${code:-000}"

  local icon
  case "$code" in
    200|301|302) icon="${G}✅${N}" ;;
    000)         icon="${D}⏸️ ${N}" ;;
    404)         icon="${Y}🔍${N}" ;;
    *)           icon="${R}⚠️ ${N}" ;;
  esac
  printf "  %s  %-48s → %s\n" "$icon" "$url" "$code"
}
