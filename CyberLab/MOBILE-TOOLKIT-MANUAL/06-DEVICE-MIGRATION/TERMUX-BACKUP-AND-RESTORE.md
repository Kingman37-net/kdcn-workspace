# Termux Backup and Restore

## Purpose

Preserve the KDCN development environment when replacing or resetting
an Android device.

## What must be preserved

- Project directories.
- Uncommitted changes.
- Shell configuration.
- Git configuration.
- Required package list.
- Scripts and local configuration.
- Repository remotes.
- SSH credentials, protected separately.
- Required local databases and application data.

## Before migration

Check each repository:

    git status
    git remote -v
    git branch --show-current

Commit and push appropriate changes after reviewing them.
Do not discard uncommitted work simply because a remote exists.

## Record installed packages

Create a package list:

    pkg list-installed > termux-packages.txt

Save this file with the environment backup.

## Archive project files

Choose the correct source directory and output location first.
Ensure the backup does not include caches, unnecessary build outputs,
or secrets that should not be copied.

Example for a specific project directory:

    tar -czf project-backup.tar.gz PROJECT_DIRECTORY

Replace PROJECT_DIRECTORY with the actual directory name.
Run the command from the directory containing that project.

## Protect credentials

Private SSH keys and other secrets require separate secure handling.
Do not place them in public repositories or an ordinary unencrypted
archive.

## Restore on the new phone

1. Install a compatible Termux distribution.
2. Update the package environment.
3. Install the packages required by the projects.
4. Restore project files.
5. Restore shell and Git configuration.
6. Restore SSH credentials securely.
7. Verify repository remotes and authentication.
8. Run project-specific tests.
9. Compare restored files with the backup.

## Verification

A backup is useful only if it can be restored.

Test restoration using a non-production copy before relying on it
for important KDCN projects.
