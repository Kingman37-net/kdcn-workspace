# Git, GitHub, and GitLab Guide

## Git

Git tracks source-code changes and maintains repository history.

Official website:
https://git-scm.com/

## GitHub

GitHub hosts repositories and provides collaboration tools.

Website:
https://github.com/

## GitLab

GitLab hosts repositories and provides collaboration and CI/CD
capabilities.

Website:
https://gitlab.com/

## Importance to KDCN

Git enables reproducible changes, reviewable history, collaboration,
and recovery from accidental edits.

GitHub and GitLab provide remote copies of repositories and support
additional collaboration workflows.

## Basic repository checks

Inside a repository:

    git status
    git remote -v
    git branch --show-current
    git log -5 --oneline

## Safe change workflow

    git status
    git diff
    git add path/to/changed-file
    git diff --cached
    git commit -m "docs: describe the change"

Push only after confirming the correct branch and remote.

## Important distinctions

- A commit is not the same as a backup.
- A local commit is not automatically pushed.
- A remote repository does not necessarily contain ignored files.
- Git does not automatically back up uncommitted changes.
- Never commit private SSH keys, passwords, or API secrets.

## New-device checklist

- [ ] Install Git in Termux.
- [ ] Restore repository URLs.
- [ ] Configure the commit identity.
- [ ] Restore SSH access securely.
- [ ] Verify access to GitHub.
- [ ] Verify access to GitLab.
- [ ] Fetch and inspect repository history.
- [ ] Test a small change in a test repository.
