# Account and Credential Recovery

## Purpose

Document safe access recovery when moving KDCN development work
to a replacement Android phone.

## Accounts to review

- Google account.
- GitHub account.
- GitLab account.
- Netlify account.
- Supabase account.
- Obsidian account or synchronization service, if used.
- TryHackMe account.

## Preparation

Before losing access to the old device:
- Confirm account recovery options.
- Verify access to the registered email address.
- Review multifactor authentication methods.
- Store recovery codes securely.
- Confirm which credentials are needed for each project.

## SSH keys

SSH keys are separate from GitHub or GitLab accounts.

If using an existing key:
1. Restore it from a protected backup.
2. Set restrictive file permissions.
3. Confirm that the corresponding public key is registered.
4. Test authentication.
5. Verify the repository remote.

Never send a private key through chat or publish it in a repository.

## Tokens and API credentials

- Revoke credentials that are lost or suspected to be exposed.
- Create new credentials when necessary.
- Use least-privilege permissions.
- Store secrets outside public source code.
- Rotate production secrets according to the applicable incident
  response procedure.

## Final verification

Confirm that access works without weakening account security.
