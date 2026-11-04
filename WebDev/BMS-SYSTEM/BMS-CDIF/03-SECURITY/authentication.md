# Authentication Standard

Authentication must be implemented centrally by BMS-API-SERVICE.

Requirements:

- Secure password hashing.
- Strong password policy.
- Rate-limited login and recovery.
- Secure access-token validation.
- Refresh-token rotation and replay protection.
- Session revocation and expiration.
- Account status enforcement.
- Secure administrator recovery.
- MFA support for privileged roles.

Tokens and secrets must never be embedded in frontend source code.
