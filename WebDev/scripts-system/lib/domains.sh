# KDCN — Canonical domain lists
# Source of truth. Update here, every script reflects it.

# ─── Public websites ───
KDCN_PUBLIC=(
  "https://www.kingmandigital.co.ke"
  "https://kingmandigital.co.ke"
  "https://cto.kingmandigital.co.ke"
  "https://store.kingmandigital.co.ke"
  "https://platform.kingmandigital.co.ke"
)

# ─── Applications ───
KDCN_APPS=(
  "https://admin.kingmandigital.co.ke"
)

# ─── Edge infrastructure ───
KDCN_EDGE=(
  "https://cdn-dev.kingmandigital.co.ke"
  "https://cdn-staging.kingmandigital.co.ke"
  "https://cdn.kingmandigital.co.ke"
  "https://media.kingmandigital.co.ke"
  "https://api.kingmandigital.co.ke"
  "https://hooks.kingmandigital.co.ke"
)

# ─── Backups & Fallbacks ───
KDCN_BACKUPS=(
  "https://origin.kingmandigital.co.ke"
  "https://gs.kingmandigital.co.ke"
)

# ─── Reserved (blueprint, not yet deployed) ───
KDCN_RESERVED=(
  "https://auth.kingmandigital.co.ke"
  "https://app.kingmandigital.co.ke"
  "https://client.kingmandigital.co.ke"
  "https://api.store.kingmandigital.co.ke"
  "https://ops.kingmandigital.co.ke"
  "https://portal.kingmandigital.co.ke"
  "https://status.kingmandigital.co.ke"
)

# ─── All hostnames ───
KDCN_ALL=(
  "${KDCN_PUBLIC[@]}"
  "${KDCN_APPS[@]}"
  "${KDCN_EDGE[@]}"
  "${KDCN_BACKUPS[@]}"
  "${KDCN_RESERVED[@]}"
)

# ─── Live hostnames only (for security scans) ───
KDCN_LIVE_HOSTS=(
  "www.kingmandigital.co.ke"
  "cto.kingmandigital.co.ke"
  "store.kingmandigital.co.ke"
  "platform.kingmandigital.co.ke"
  "admin.kingmandigital.co.ke"
  "cdn-dev.kingmandigital.co.ke"
  "cdn-staging.kingmandigital.co.ke"
  "cdn.kingmandigital.co.ke"
  "media.kingmandigital.co.ke"
  "api.kingmandigital.co.ke"
  "hooks.kingmandigital.co.ke"
  "origin.kingmandigital.co.ke"
  "gs.kingmandigital.co.ke"
)

# ─── Bare subdomains (for DNS checks) ───
KDCN_SUBDOMAINS=(
  "www" "cto" "store" "platform" "admin"
  "cdn-dev" "cdn-staging" "cdn" "media"
  "api" "hooks" "origin" "gs" "auth" "app" "client"
  "portal" "ops" "status"
)
