# Security Baseline

## Identity

Use secure password hashing, controlled session management,
token expiration and safe recovery procedures.

## Authorization

Enforce role and permission checks on the server.
Check resource ownership and group/tenant boundaries.

## Application security

- Validate untrusted input.
- Protect against injection and common web vulnerabilities.
- Apply rate limits to sensitive endpoints.
- Use secure headers and appropriate CORS policies.
- Avoid exposing stack traces and internal secrets.

## Data protection

Encrypt sensitive data in transit.
Restrict access to private member and financial records.
Keep backups protected and test restoration.

## Audit

Record security-sensitive and financial actions with actor,
time, affected resource and outcome where appropriate.
