# KDCN Infrastructure Monitoring Register

## Purpose
Maintain a central record of the monitoring arrangements for KDCN
websites, backend services, scheduled tasks, and repositories.

## Monitoring Register

| Asset | Monitoring Method | Purpose | Status |
|---|---|---|---|
| kingmandigital.co.ke | UptimeRobot or equivalent | Public website availability | To verify |
| kdcn-store.netlify.app | UptimeRobot or equivalent | Store availability | To verify |
| kdcn-digital-platform.netlify.app | UptimeRobot or equivalent | Digital platform availability | To verify |
| cto-website.netlify.app | UptimeRobot or equivalent | CTO website availability | To verify |
| Supabase services | Application checks and provider logs | Backend diagnostics | To verify |
| Scheduled backups | Healthchecks.io, if configured | Detect missed jobs | To configure |
| Repository synchronization | Git diagnostics and remote checks | Detect push or synchronization failures | To configure |

These entries are planning records, not confirmation that a monitor
has already been installed or configured.

## Incident Procedure
1. Identify the affected asset.
2. Record the alert time and observed symptoms.
3. Confirm the problem using an independent check where possible.
4. Inspect relevant provider status pages, deployment history, or logs.
5. Apply a controlled fix.
6. Confirm recovery.
7. Record the root cause and preventive action.

## Review Schedule
Review important monitors and notification destinations monthly and
after major infrastructure changes.

## Security Requirements
- Do not record passwords, private keys, or secret tokens here.
- Restrict access to monitoring dashboards.
- Use multi-factor authentication where available.
- Keep a separate record of incident details that contain sensitive data.

## Last Review
Not yet recorded.
