#!/usr/bin/env bash
# KDCN — Server fingerprint
# Shows server headers for all public websites.

set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib/domains.sh"
source "$SCRIPT_DIR/lib/output.sh"

title "KDCN — Server Fingerprint"

for url in "${KDCN_PUBLIC[@]}"; do
  echo ""
  echo "  === $url ==="
  curl -sI --max-time 8 "$url" 2>/dev/null \
    | grep -iE "^(server|x-powered-by|cf-ray|cf-cache-status|via|x-vercel|cloudflare)" \
    | sed 's/^/    /'
done

echo ""
hr
echo "  Done."
hr
echo ""
