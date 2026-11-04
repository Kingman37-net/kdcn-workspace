# Rollback and Recovery Policy

Every significant release must define:

- Previous application version.
- Database compatibility.
- Backup status.
- Rollback procedure.
- Forward-recovery alternative.
- Data integrity checks.
- Responsible operator.

Do not blindly reverse financial or irreversible database changes.
Prefer reviewed forward-recovery procedures where necessary.
