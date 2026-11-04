# BMS-CDIF Project Charter

## Purpose

Provide the central governance framework for the BODMAS CHAMAA
Digital System.

## Objectives

1. Maintain one documented system architecture.
2. Define clear ownership for all repositories.
3. Coordinate cross-repository development.
4. Establish security and quality standards.
5. Govern integration and release changes.
6. Maintain a controlled implementation roadmap.

## Authority boundaries

BMS-CDIF defines system-wide standards.

Each application repository owns its implementation.

BMS-API-SERVICE owns central business logic and API execution.

BMS-DATABASE owns schema definitions and migration history.

BMS-HOOK-SERVICE owns external event reception and processing
boundaries, subject to trusted API validation.

## Governance

Architecture-changing proposals must be documented, reviewed
and communicated to affected repository maintainers.

No documentation alone constitutes production approval.
