# Supabase Guide

## Purpose

Supabase provides backend services including PostgreSQL databases,
authentication, storage, and related application APIs.

Official website:
https://supabase.com/

Dashboard:
https://supabase.com/dashboard

## Importance to KDCN

Supabase can provide the data and backend services required by
KDCN applications and customer-facing systems.

## Recommended workflow

1. Open the dashboard.
2. Authenticate with the correct account.
3. Select the intended project.
4. Check project status and service configuration.
5. Review database access policies.
6. Test changes in development before production.
7. Back up important data and test restoration.

## Security requirements

- Enable appropriate authentication.
- Apply least-privilege database access.
- Review Row Level Security policies where applicable.
- Never expose a service-role key in browser code.
- Keep secrets out of public Git repositories.
- Protect database credentials.
- Avoid making production policy changes without testing.

## New-device checklist

- [ ] Sign in to Supabase.
- [ ] Verify access to the intended projects.
- [ ] Confirm that production data remains protected.
- [ ] Recreate the dashboard shortcut.
- [ ] Verify that required project configuration is documented securely.
