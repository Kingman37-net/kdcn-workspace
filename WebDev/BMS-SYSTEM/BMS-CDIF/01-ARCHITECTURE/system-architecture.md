# BMS System Architecture

## Architecture model

BMS uses independently maintained repositories connected through
defined service boundaries and versioned contracts.

## Logical flow

Frontend portals
    |
    v
BMS-API-SERVICE
    |
    +---- BMS-DATABASE
    |
    +---- BMS-HOOK-SERVICE
    |
    +---- Private file storage

BMS-CDN-ASSETS serves approved public static assets.

BMS-CDIF governs cross-system architecture and standards.

## Core rules

- The API is the trusted business-logic boundary.
- The database is the authoritative persistence layer.
- Financial operations are controlled by server-side workflows.
- External callbacks are not trusted without validation.
- Portals receive only data authorized for their users.
- Private documents require authenticated access.
