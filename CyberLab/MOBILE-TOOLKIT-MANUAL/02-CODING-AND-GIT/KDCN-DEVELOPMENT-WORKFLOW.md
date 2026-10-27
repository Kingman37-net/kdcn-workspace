# KDCN Development Workflow

## Objective

Define a repeatable workflow for changing, testing, documenting,
and preserving KDCN software projects.

## 1. Identify the project

Confirm the repository path and project purpose before editing.

## 2. Inspect the current state

    git status
    git branch --show-current
    git remote -v

Do not overwrite existing work without understanding its state.

## 3. Make a focused change

Use Termux for terminal-based work and larger repositories.
Use Acode or Spck for convenient mobile editing.

## 4. Test the change

Run the project's documented tests and validation commands.
Do not assume that a successful save means the project works.

## 5. Review the diff

    git diff
    git diff --check

Confirm that only intended files changed.

## 6. Commit

Use a concise commit message describing the change.

## 7. Push

Verify the intended branch and remote before pushing.

## 8. Preserve documentation

Update the project's README or relevant documentation when its
purpose, installation, configuration, or usage changes.

## KDCN security requirements

- Do not commit secrets.
- Do not disable security checks merely to make a build pass.
- Use authorized testing environments.
- Keep production and development credentials separate.
- Document important configuration changes.
