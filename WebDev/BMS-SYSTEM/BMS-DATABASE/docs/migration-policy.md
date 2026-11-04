# Database Migration Policy

- Treat committed migrations as the authoritative, ordered history of schema changes.
- Never edit an already-applied production migration; create a new forward migration.
- Review constraints, indexes, foreign keys, RLS policies and data backfills together.
- Test migrations against a disposable development database before staging.
- Use synthetic test data only.
- Take and verify backups before material production changes.
- Define rollback or forward-recovery steps for every production migration.
- Keep database credentials and live backups outside Git.
- Restrict privileged database roles; enable and test row-level security for exposed tables where appropriate.
