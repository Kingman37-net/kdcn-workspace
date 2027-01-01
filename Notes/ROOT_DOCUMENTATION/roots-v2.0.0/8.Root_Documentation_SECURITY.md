# Security Policy - KDCN37K

**Workspace:** KDCN37K - KINGMAN DIGITAL CYBER NETWORK
**Version:** v2.0.0
**Maintainer:** KINGMAN KE - KENNEDY KITHIYA KITANGA

> **Core principle:** Trust is earned through consistency, security, verification, documentation, and demonstrated capability.

---

## Supported Versions

**2.0.x:** Supported. Security fixes and updates.
**1.1.x:** Not supported. Upgrade to 2.0.x.
**1.0.x:** Not supported. Upgrade to 2.0.x.

Only the latest 2.0.x release receives security fixes.

## Scope

This policy covers KDCN37K workspace: scripts, configs, docs, CyberLab, Tools, WebDev, Core, and automation.

This policy does NOT cover:
- Third party tools themselves, like nikto, sqlmap, exiftool, yt-dlp. Report those to their own maintainers.
- Personal devices, personal accounts, or client systems outside KDCN37K.
- Social engineering or physical security.

## Hard Rules

1. **No secrets in Git.** Never commit passwords, tokens, private keys, credentials, API keys, client data, backup keys, OAuth tokens. If you accidentally commit a secret, rotate it immediately, do not just delete the file.
2. **Least privilege.** Tools and scripts get only access they need.
3. **Separation of environments.** Lab experiments in KDCN37K, validation in KDCN47K, trusted integration in KDCN OS. Lab tools do not auto run in trusted environment.
4. **Explicit approval.** No auto integration. No auto modification of shell startup by Core.
5. **Backup and recovery.** Important assets must have tested recovery path. Backups must exclude secrets and temp SSH sockets.
6. **Logs.** Logs must not contain secrets. Logs are excluded from version control.

## Reporting a Vulnerability

If you discover a security vulnerability in KDCN37K, report it immediately to:

**Email:** kingmandigitalcybernetwork@gmail.com
**Subject:** KDCN37K Security Report - [Short description]

Include:
- What you found, where, and how to reproduce
- Impact, what could an attacker do
- Suggested fix if you have one
- Your contact, so we can follow up

Do NOT disclose the vulnerability publicly until it has been addressed and we confirm fix.

## Disclosure Process

1. You report privately.
2. We confirm receipt within 48 hours.
3. We assess, fix, and test.
4. We release fix and update CHANGELOG with Security entry.
5. After fix is released, public disclosure is allowed with credit if you want it.

## What We Do After A Report

- Rotate any exposed secret
- Fix code and config
- Test fix in Lab before promotion
- Update CHANGELOG and VERSION if needed
- Document lesson in Docs/Security if relevant

## For Contributors

- Do not test vulnerabilities on client systems or live systems without written permission.
- Do not use KDCN37K tools for unauthorized access, data theft, or disruption.
- Defensive security only. Lab is for learning and defense.
- Follow CONTRIBUTING.md and CODE_OF_CONDUCT.md.

---

**KDCN37K - KINGMAN DIGITAL CYBER NETWORK**
*Learn deliberately. Validate rigorously. Integrate responsibly.*
