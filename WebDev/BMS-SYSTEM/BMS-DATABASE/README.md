# Bms Database

> Central database repository for BODMAS CHAMA, maintaining PostgreSQL schemas, migrations, seed data, indexes, relationships, and database documentation for the integrated digital platform.

## Purpose

The source-controlled database definition and migration history for BODMAS CHAMA.

## Responsibilities

- Maintain reviewed, ordered SQL migrations and schema definitions.
- Document tables, relationships, indexes, constraints and access policies.
- Maintain safe development seed data that contains no real member information.
- Document backup, restore, migration and release procedures.

## Out of scope and security boundaries

- Never commit production database dumps, private backups or live member data.
- Never store Supabase passwords, service-role keys or other credentials in SQL files.
- Apply production schema changes through reviewed migrations, not undocumented dashboard edits.

## Architecture

This repository is one independently versioned component of the BODMAS CHAMA
hybrid digital architecture. It integrates with the central BMS API and other
services through documented, version-controlled interfaces. It is not a
standalone replacement for the complete BODMAS CHAMA system.

## Local development

1. Clone this repository.
2. Read the component-specific instructions in this README and `docs/`.
3. Copy `.env.example` to `.env` only when environment variables are required.
4. Use synthetic development data and non-production credentials.
5. Run the checks documented by this component before committing.

Do not commit `.env`, credentials, production database files or real member data.

## Deployment

Deploy this service on a runtime that supports its server-side execution model. Configure its health check, HTTPS endpoint, environment variables, logs, restart policy and monitoring in the selected hosting provider. Do not deploy backend services as static sites.

## Repository conventions

- Keep changes limited to this component's responsibility.
- Document API, data model or configuration changes.
- Coordinate breaking changes with dependent repositories.
- Use pull requests and review security-sensitive changes before release.

## Related repositories

- `BMS-PUBLIC-SITE`
- `BMS-MEMBERS-PORTAL`
- `BMS-ADMIN-PORTAL`
- `BMS-API-SERVICE`
- `BMS-HOOK-SERVICE`
- `BMS-CLIENTS-PORTAL`
- `BMS-CDN-ASSETS`
- `BMS-DATABASE`

## Ownership and licence

See [LICENSE](LICENSE) and [SECURITY.md](SECURITY.md).
