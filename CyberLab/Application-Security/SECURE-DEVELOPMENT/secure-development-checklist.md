# Secure Development Checklist

## Design
- [ ] Assets, trust boundaries, and data flows are documented.
- [ ] Threats and security requirements are reviewed.
- [ ] Authentication and authorization responsibilities are explicit.

## Implementation
- [ ] Input is validated at trust boundaries.
- [ ] Output is encoded for its destination context.
- [ ] Secrets are supplied through protected configuration.
- [ ] Errors avoid exposing internal data.
- [ ] Dependencies are reviewed and versioned.

## Review and Release
- [ ] Changes receive peer or maintainer review.
- [ ] Automated checks are interpreted, not blindly trusted.
- [ ] Test data is synthetic.
- [ ] Deployment permissions are restricted.
- [ ] Rollback and post-release verification are documented.
