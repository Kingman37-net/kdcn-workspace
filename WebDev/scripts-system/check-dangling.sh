#!/usr/bin/env bash
# KDCN — Dangling subdomain check (CNAME takeover risk)
# Uses lib/domains.sh for canonical subdomain list.

set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib/domains.sh"
source "$SCRIPT_DIR/lib/output.sh"

DNS="1.1.1.1"

title "KDCN — Dangling Subdomain Check"

section "CNAME + A records for all subdomains"
for sub in "${KDCN_SUBDOMAINS[@]}"; do
  fqdn="${sub}.kingmandigital.co.ke"
  cname=$(dig +short @"$DNS" "$fqdn" CNAME 2>/dev/null | head -1)
  a=$(dig +short @"$DNS" "$fqdn" A 2>/dev/null | head -1)

  icon="  "
  if [[ -z "$cname" && -z "$a" ]]; then
    icon="${D}⏸️ ${N}"   # not deployed
  elif [[ -n "$cname" ]]; then
    icon="${G}✅${N}"     # has CNAME → real origin
  elif [[ -n "$a" ]]; then
    icon="${G}✅${N}"     # has A record → real origin
  fi

  printf "  %s  %-15s CNAME=%-32s A=%s\n" \
    "$icon" "$sub" "${cname:-—}" "${a:-—}"
done

echo ""
hr
echo "  ⏸️  = No DNS record (safe)  |  ✅ = Has DNS record"
echo "  ⚠️  = Check for CNAME pointing at non-existent origin"
hr
echo ""
