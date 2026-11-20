# KDCN Scripts System

Web operations and disaster recovery scripts for the KDCN ecosystem.

## Scripts

| Script | Purpose | When to run |
|---|---|---|
| `check-sites.sh` | Health check all hostnames (Including Backups) | Before/after deploys |
| `security-scan.sh` | HTTP→HTTPS, headers, TLS, dangling DNS | Weekly |
| `check-dangling.sh` | DNS CNAME takeover risk | Weekly |
| `fingerprint.sh` | Server headers fingerprinting | As needed |
| `failover.sh` | **Emergency DNS switch to Google Sites fallback** | When Netlify/GitHub drops |

## Structure

```

scripts-system/
├── README.md
├── failover.sh         ← EMERGENCY KILL SWITCH (Cloudflare API)
├── lib/
│   ├── domains.sh      ← SINGLE SOURCE OF TRUTH for hostnames
│   └── output.sh       ← shared colors + check_url helper
├── check-sites.sh
├── security-scan.sh
├── check-dangling.sh
└── fingerprint.sh

```

## Architecture: Multi-Cloud DR Plan

1. **Primary:** `www.kingmandigital.co.ke` (Netlify)
2. **Backup 1:** `origin.kingmandigital.co.ke` (GitHub Pages - Full Codebase)
3. **Backup 2:** `gs.kingmandigital.co.ke` (Google Sites - Ultimate Fallback)

If the primary goes down, run `./failover.sh` to instantly route traffic to the Google Sites backup via Cloudflare API.

## Conventions

- Every script sources `lib/domains.sh` + `lib/output.sh`
- No script declares its own hostname list
- Colors come from `lib/output.sh`
- **Never commit API tokens to git.** Use environment variables in production.
