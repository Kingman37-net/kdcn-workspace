# API Integration Standard

## Contract rules

- Use HTTPS.
- Introduce versioned routes such as /api/v1/.
- Publish endpoint request and response contracts.
- Validate all input server-side.
- Use consistent response and error structures.
- Apply pagination to collection endpoints.
- Enforce resource-level authorization.
- Document breaking changes.

## Financial requests

Use server-controlled amounts, transactional updates and
idempotency controls.

Never accept browser-calculated balances as authoritative.

## Compatibility

Coordinate API changes with every consuming portal before release.
