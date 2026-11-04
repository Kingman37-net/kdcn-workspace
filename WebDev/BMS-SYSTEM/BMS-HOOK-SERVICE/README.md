# Bms Hook Service

> Secure webhook and payment integration service for BODMAS CHAMA, handling Safaricom M-PESA Daraja callbacks, payment notifications, transaction verification, and automated payment record processing.

## Purpose

The server-to-server integration boundary for payment providers and other trusted external event sources.

## Responsibilities

- Receive configured payment-provider callbacks over HTTPS.
- Validate callback structure and correlate events with locally initiated payment requests.
- Pass events to the central API through an authenticated server-to-server channel.
- Support idempotent processing, event tracing and safe operational logging.

## Out of scope and security boundaries

- A callback arriving is not, by itself, sufficient proof that funds were received.
- Do not log PINs, access tokens, full credentials or unnecessary personal data.
- Do not expose provider secrets or internal shared secrets in frontend code.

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
