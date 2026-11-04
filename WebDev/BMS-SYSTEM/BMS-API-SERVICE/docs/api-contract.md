# API Contract and Versioning

## Rules

- Publish and maintain an API contract for every endpoint consumed by a frontend.
- Prefer explicit versioning for public or cross-repository contracts (for example `/api/v1/...`) when introduced through a planned migration.
- Validate request bodies, query parameters, identifiers and state transitions on the server.
- Return consistent error envelopes without exposing stack traces or secrets.
- Authenticate protected requests and enforce resource-level authorisation.
- Use pagination and bounded filters for potentially large collections.
- Record audit events for sensitive membership, financial, loan and administrative actions.

## Financial operations

Use server-side decimal-safe arithmetic and database transactions for financial
updates. Do not trust balances or amounts calculated by the browser. Design
mutations to be idempotent where retries are possible. Preserve an immutable
transaction/audit history and define reconciliation procedures.

## Compatibility

Document request/response changes and coordinate them with the member, admin,
public and clients portal repositories before deployment.
