# KDCN Scripts System

Web operations scripts for the KDCN ecosystem.

## Scripts

| Script | Purpose | When to run |
|---|---|---|
| `check-sites.sh` | Health check all 19 hostnames | Before/after deploys |
| `security-scan.sh` | HTTP→HTTPS, headers, TLS, dangling DNS | Weekly |
| `check-dangling.sh` | (review needed) | |
| `fingerprint.sh` | (review needed) | |

## Structure

```

scripts-system/
├── README.md
├── lib/
│   ├── domains.sh      ← SINGLE SOURCE OF TRUTH for hostnames
│   └── output.sh       ← shared colors + check_url helper
├── check-sites.sh
├── security-scan.sh
├── check-dangling.sh
└── fingerprint.sh

```

## Adding a new hostname

**Edit ONLY `lib/domains.sh`.** All scripts update automatically.

1. Add to `KDCN_PUBLIC`, `KDCN_APPS`, `KDCN_EDGE`, or `KDCN_RESERVED`
2. If live → also add to `KDCN_LIVE_HOSTS`
3. If subdomain → also add to `KDCN_SUBDOMAINS`
4. Run `./check-sites.sh` to verify

## Conventions

- Every script sources `lib/domains.sh` + `lib/output.sh`
- No script declares its own hostname list
- Colors come from `lib/output.sh`

## Backup

Tracked by `kdcn-workspace` git repo at `~/KDCN37K`.
