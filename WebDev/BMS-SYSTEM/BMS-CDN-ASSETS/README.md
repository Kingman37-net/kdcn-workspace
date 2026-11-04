# Bms Cdn Assets

> Centralised static asset and content delivery resources for BODMAS CHAMA, organising public images, logos, stylesheets, scripts, icons, and frontend resources.

## Purpose

The controlled source repository for reusable, non-sensitive static assets and delivery configuration.

## Responsibilities

- Organise approved public logos, images, icons, fonts and shared frontend assets.
- Maintain predictable asset paths and versioning conventions.
- Support cache-friendly delivery through the configured hosting or CDN provider.
- Document ownership, licensing and usage restrictions for supplied assets.

## Out of scope and security boundaries

- Do not store private member documents, identity documents, statements or financial records here.
- Do not store secrets or environment-specific credentials in public assets.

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

This repository is intended for independent deployment. Configure the hosting provider to publish the `public` directory. The accompanying `netlify.toml` sets this publish directory as a starting configuration. Confirm the custom domain, HTTPS, environment configuration and deploy preview settings in the hosting dashboard.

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
