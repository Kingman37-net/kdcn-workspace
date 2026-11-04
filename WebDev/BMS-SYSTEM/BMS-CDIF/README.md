# BMS-CDIF

## BMS Central Development and Integration Framework

BMS-CDIF is the central architecture, engineering governance and
integration coordination repository for the BODMAS CHAMAA Digital System.

## Mission

Establish consistent engineering standards, security policies, architecture
decisions and integration contracts across all BMS repositories.

## Repository ecosystem

1. BMS-PUBLIC-SITE
2. BMS-MEMBERS-PORTAL
3. BMS-ADMIN-PORTAL
4. BMS-API-SERVICE
5. BMS-HOOK-SERVICE
6. BMS-CLIENTS-PORTAL
7. BMS-CDN-ASSETS
8. BMS-DATABASE
9. BMS-CDIF

## Responsibilities

- System-wide architecture and technical governance.
- Repository ownership and service boundaries.
- Cross-repository API and event contracts.
- Security and data-protection standards.
- Engineering, testing and code-review standards.
- Deployment and operational governance.
- Architecture decisions and implementation roadmap.

## Architectural principles

- Independent repositories with clearly defined ownership.
- Centralized business logic through BMS-API-SERVICE.
- Authoritative data structures managed by BMS-DATABASE.
- Verified payment events through BMS-HOOK-SERVICE.
- Server-side authorization for protected operations.
- Auditable and controlled financial transactions.
- Separate development, staging and production environments.
- No secrets, credentials or private member records in Git.

## Important boundary

BMS-CDIF does not replace the eight application repositories.
It coordinates their architecture and integration.

It does not store production databases, application secrets,
member documents or payment credentials.

## Development status

Foundation and governance documentation phase.

Documentation in this repository defines intended standards.
It does not imply that the corresponding application features
have already been implemented or production-certified.
