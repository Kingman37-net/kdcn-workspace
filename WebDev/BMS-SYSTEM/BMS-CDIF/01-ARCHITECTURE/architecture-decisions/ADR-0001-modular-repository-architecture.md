# ADR-0001: Modular Repository Architecture

- Status: Accepted as the initial architecture direction
- Date: 2026-11-03

## Context

The BODMAS CHAMAA platform contains multiple independently
maintained application and service components.

## Decision

Maintain eight component repositories and one central governance
repository, BMS-CDIF.

## Consequences

Positive:
- Clear component ownership.
- Independent development and release management.
- Controlled cross-repository integration.
- Central architecture documentation.

Trade-offs:
- API contracts require coordination.
- Cross-repository testing is necessary.
- Releases may require dependency management.

## Preservation

The original BMS-CHAMA-SYSTEM remains a separate reference baseline.
It is not merged into the new modular repositories automatically.
