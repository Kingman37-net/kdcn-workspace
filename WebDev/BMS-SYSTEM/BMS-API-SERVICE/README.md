# Bms Api Service

> Central backend API for BODMAS CHAMA, managing authentication, authorisation, membership, financial transactions, contributions, loans, investments, governance, and communication between platform applications and the database.

## Purpose

The central application backend and trusted business-logic layer for BODMAS CHAMA.

## Responsibilities

- Expose documented application endpoints to authorised frontend clients.
- Validate identity, permissions, input and business rules on the server.
- Coordinate membership, finance, contributions, loans, investments and governance workflows.
- Integrate with the database and record security-sensitive actions in audit logs.

## Out of scope and security boundaries

- Never commit .env files, private keys, production database files or real member records.
- Never expose Supabase service-role credentials to a browser or public client.
- Do not mark a payment as paid solely because a client says it succeeded.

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
