# Development Workflow

## Branching

- main: reviewed and releasable code.
- feature branches: isolated implementation work.
- fix branches: targeted corrections.
- release branches: only when release coordination requires them.

## Change sequence

1. Identify the owning repository.
2. Review dependencies and contracts.
3. Create a focused branch.
4. Implement and test the change.
5. Review security and data implications.
6. Submit a pull request.
7. Obtain approval.
8. Merge and document the change.

## Protection

Do not force-push shared main branches.
Do not bypass review for security-sensitive or financial changes.
Do not commit generated secrets or production data.
