# Change Management

## 1. Objective

Control changes to CyberLab and prevent unreviewed experiments from affecting stable tools, project records, or operational environments.

## 2. Change classes

- **Documentation:** README updates, notes, templates, and references.
- **Structure:** adding, moving, or renaming directories and files.
- **Tooling:** adding/updating/removing scripts, packages, and dependencies.
- **Environment:** changes to Termux, Android, network settings, VM configuration, or shared storage.
- **Operational promotion:** a change proposed for BMS, Chama, or another non-lab system. This always requires that system's separate process.

## 3. Required change record

Record the change ID, requestor, reason, files/systems affected, risk, dependencies, test plan, backup location, approval, implementation result, verification, and rollback approach.

## 4. Procedure

1. Describe the requested change and its intended outcome.
2. Identify affected directories, files, dependencies, and connected systems.
3. Review authorization, security, compatibility, and data-handling requirements.
4. Create and verify a backup where needed.
5. Preview the change and review the exact planned operations.
6. Obtain approval before implementation.
7. Implement the smallest reasonable change.
8. Verify the result and record any deviations.
9. Roll back if acceptance conditions fail or unexpected impact occurs.
10. Update documentation and close the change record.

## 5. Migration rule

A structure migration must preserve existing content, avoid overwriting unknown files, and keep a recoverable copy of any file intentionally replaced. Prefer additive changes and verify the result after migration.
