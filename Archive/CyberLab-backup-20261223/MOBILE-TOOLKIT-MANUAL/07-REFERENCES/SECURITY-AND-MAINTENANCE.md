# Security and Maintenance

## Purpose

Record the security requirements for maintaining the KDCN mobile
toolkit over time.

## Application maintenance

- Prefer maintained applications with security updates.
- Check release and support status before migrating.
- Remove applications that are no longer needed.
- Review permissions.
- Download from trusted sources.
- Verify signatures where supported.

## Repository maintenance

- Review changes before committing.
- Keep README files and project descriptions current.
- Use clear commit messages.
- Back up important repositories and local-only files.
- Keep secrets out of source control.

## Cloud security

- Use appropriate multifactor authentication.
- Apply least-privilege access.
- Protect account recovery methods.
- Review team membership and service permissions.
- Test backup restoration.
- Rotate exposed credentials.

## Android migration

Application data may remain local to the old device.
Reinstalling an application does not guarantee restoration of its data.

Identify and test the backup method for each application separately.

## Review schedule

Review the toolkit periodically and whenever:
- A tool changes publisher or distribution method.
- A browser loses security support.
- A download link changes.
- Android compatibility changes.
- A credential or device is compromised.
- A project changes its architecture.

## Review record

Last reviewed:
Reviewer:
Changes made:
Outstanding issues:
