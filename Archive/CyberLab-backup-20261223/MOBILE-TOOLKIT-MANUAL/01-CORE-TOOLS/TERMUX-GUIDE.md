# Termux Guide

## Purpose

Termux provides an Android terminal environment with packages for
command-line tools, programming, scripting, and development.

Official project:
https://github.com/termux/termux-app

Project website:
https://termux.dev/

## Importance to KDCN

Termux is the primary command-line workstation for:

- Git repository management.
- Python and shell scripting.
- Project automation.
- Development and testing.
- File management.
- Cybersecurity learning in authorized environments.
- Managing KDCN project directories.

## Initial setup

After installing Termux from a trusted, compatible source:

    pkg update
    pkg upgrade
    pkg install git openssh nano python

Request shared-storage access only if required:

    termux-setup-storage

The command may display an Android permission prompt.

## Verify the environment

    printf 'Home: %s\n' "$HOME"
    printf 'Shell: %s\n' "$SHELL"
    git --version
    ssh -V
    python --version

## KDCN project organization

The existing workspace includes:

    ~/KDCN37K/CyberLab

Keep project-specific files in their designated directories.
Avoid moving or renaming existing repositories without checking
their Git configuration and dependent scripts.

## Git configuration

Set the identity used for commits:

    git config --global user.name "YOUR_NAME"
    git config --global user.email "YOUR_VERIFIED_EMAIL"

Replace the example values with your own details.

## SSH security

- Protect private keys with appropriate file permissions.
- Never publish private keys or access tokens.
- Keep an encrypted or otherwise securely protected backup.
- Verify repository remotes before pushing.
- Use separate keys where appropriate for separate environments.

## Important compatibility rule

Termux installations from different distribution sources can use
different signing keys. Install Termux and its add-ons from compatible
sources to avoid update and signature conflicts.

## New-device recovery

Application installation does not restore the old environment.

Also restore and verify:
- Project files.
- Shell configuration.
- Git configuration.
- Required packages.
- Repository remotes.
- SSH credentials.
- Project-specific environment settings.

See `../06-DEVICE-MIGRATION/TERMUX-BACKUP-AND-RESTORE.md`.
