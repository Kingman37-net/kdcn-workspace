# Complete New-Device Setup
## KDCN Mobile Development and CyberLab Migration

### Purpose
Use this checklist when replacing or resetting the Android phone used
for KDCN development and cybersecurity learning.

## Phase 1: Prepare the Existing Device
- [ ] Confirm that important projects are committed to Git.
- [ ] Push pending changes to the correct remote repositories.
- [ ] Copy important documents to a separate backup location.
- [ ] Verify that the mobile toolkit manual contains its image and guides.
- [ ] Check that important files can actually be opened.
- [ ] Back up Termux configuration and required project data.
- [ ] Identify account recovery methods before losing access to the device.

## Phase 2: Protect Credentials
- [ ] Confirm access to the primary email account.
- [ ] Confirm access to GitHub and GitLab.
- [ ] Confirm access to Netlify, Supabase, and Cloudflare as applicable.
- [ ] Confirm access to Google Drive.
- [ ] Review multi-factor authentication and recovery options.
- [ ] Transfer private keys only through a secure method when necessary.
- [ ] Never place passwords, tokens, or private keys in public repositories.

## Phase 3: Prepare the New Android Device
- [ ] Update Android and security patches.
- [ ] Install applications from trusted official sources.
- [ ] Configure device access controls and recovery protections.
- [ ] Review application permissions.
- [ ] Install Termux from a trusted, maintained distribution source.
- [ ] Install the required mobile editors and documentation applications.

## Phase 4: Restore Termux
- [ ] Restore required project files.
- [ ] Reinstall packages using an appropriate package installation process.
- [ ] Restore shell configuration after checking its contents.
- [ ] Restore Git configuration.
- [ ] Reconfigure SSH authentication securely.
- [ ] Verify repository remotes and branch names.
- [ ] Test Git fetch, status, and push operations as appropriate.

Do not assume that copying the Termux home directory alone creates a
fully functional installation on a different device.

## Phase 5: Verify KDCN Projects
- [ ] Confirm the required repositories are present.
- [ ] Inspect Git status for unexpected changes.
- [ ] Verify that project documentation opens correctly.
- [ ] Test essential development commands.
- [ ] Confirm that required environment variables and secrets are
      restored securely.
- [ ] Test deployment workflows only after verifying the target project.

## Phase 6: Verify Backups
- [ ] Open the local-storage copy of the mobile toolkit manual.
- [ ] Confirm that the JPEG image is present.
- [ ] Count and inspect Markdown files.
- [ ] Confirm the remote repository contains the latest changes.
- [ ] Test restoration of a representative project file.

## Completion Record
Device:
Migration date:
Repositories verified:
Backups verified:
Outstanding issues:

Do not record passwords, recovery codes, or private keys in this form.
