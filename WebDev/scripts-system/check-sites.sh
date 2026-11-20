#!/usr/bin/env bash
# KDCN — Ecosystem health check

set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/lib/domains.sh"
source "$SCRIPT_DIR/lib/output.sh"

title "🔍  KDCN Ecosystem Status"

section "Public Websites"
for url in "${KDCN_PUBLIC[@]}"; do check_url "$url"; done

section "Applications"
for url in "${KDCN_APPS[@]}"; do check_url "$url"; done

section "Edge Infrastructure"
for url in "${KDCN_EDGE[@]}"; do check_url "$url"; done

section "Backups & Fallbacks"
for url in "${KDCN_BACKUPS[@]}"; do check_url "$url"; done

section "Reserved (not yet deployed)"
for url in "${KDCN_RESERVED[@]}"; do check_url "$url"; done

echo ""
hr
echo "  ✅ = Live  |  ⏸️ = Not deployed  |  🔍 = 404  |  ⚠️ = Error"
hr
echo ""
