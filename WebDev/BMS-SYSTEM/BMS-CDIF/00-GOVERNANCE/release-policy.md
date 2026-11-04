# Release Policy

## Release environments

- Development
- Staging
- Production

## Requirements

- Review changes before release.
- Verify affected API and database contracts.
- Run relevant automated tests.
- Review migrations and backup readiness.
- Confirm environment-specific configuration.
- Define rollback or forward-recovery procedures.
- Record release version and changes.

## Cross-repository releases

Coordinate dependent repository releases where API contracts,
database structures or event formats change.

A successful Git push is not evidence of a successful deployment.
