#!/usr/bin/env bash
# KDCN — Security scan (all live hosts including backups)

set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib/domains.sh"
source "$SCRIPT_DIR/lib/output.sh"

DNS="1.1.1.1"

title "KDCN SECURITY SCAN — $(date)"

# ─── 1. HTTP → HTTPS redirect ───
section "1. HTTP → HTTPS redirect check"
for host in "${KDCN_LIVE_HOSTS[@]}"; do
  code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "http://${host}/" 2>/dev/null || echo "000")
  printf "  %-48s →  HTTP returns %s\n" "$host" "$code"
done

# ─── 2. Security headers ───
section "2. Security headers"
for host in "${KDCN_LIVE_HOSTS[@]}"; do
  echo ""
  echo "  === https://$host ==="
  curl -sI --max-time 8 "https://$host/" 2>/dev/null \
    | grep -iE "strict-transport|content-security|x-frame|x-content-type|referrer-policy|permissions-policy" \
    | sed 's/^/    /'
done

# ─── 3. Server fingerprint ───
section "3. Server fingerprint"
for host in "${KDCN_LIVE_HOSTS[@]}"; do
  echo ""
  echo "  === https://$host ==="
  curl -sI --max-time 8 "https://$host/" 2>/dev/null \
    | grep -iE "^(server|x-powered-by|cf-cache-status|via)" \
    | sed 's/^/    /'
done

# ─── 4. Dangling subdomain check ───
section "4. Dangling subdomain check (CNAME takeover risk)"
for sub in "${KDCN_SUBDOMAINS[@]}"; do
  cname=$(dig +short @"$DNS" "$sub.kingmandigital.co.ke" CNAME 2>/dev/null | head -1)
  a=$(dig +short @"$DNS" "$sub.kingmandigital.co.ke" A 2>/dev/null | head -1)
  printf "    %-15s CNAME=%-35s A=%s\n" "$sub" "${cname:-none}" "${a:-none}"
done

# ─── 5. TLS quick check ───
section "5. SSL/TLS quick check"
for host in "${KDCN_LIVE_HOSTS[@]}"; do
  echo ""
  echo "  === https://$host ==="
  echo | openssl s_client -connect "${host}:443" -servername "${host}" 2>/dev/null \
    | grep -E "Protocol|Cipher" \
    | sed 's/^/    /'
done

echo ""
hr
echo "  Done."
hr
echo ""
