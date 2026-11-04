# BMS CHAMA — Multi-Repository Workspace Guide

## 1. Workspace Overview

The BMS CHAMA system is organised into nine independent Git repositories
under the GitHub organisation:

`BODMAS-CHAMAA-DIGITAL-SYSTEM`

Each component has its own repository, Git history, remote origin and
development lifecycle.

The parent `KDCN37K` repository maintains workspace-level documentation
and tooling. It does not own or replace the Git histories of the nine
BMS component repositories.

## 2. Repository Structure

| Repository | Responsibility |
|---|---|
| `BMS-PUBLIC-SITE` | Public-facing BMS website |
| `BMS-MEMBERS-PORTAL` | Member-facing portal |
| `BMS-ADMIN-PORTAL` | Administrative interface |
| `BMS-API-SERVICE` | Backend API services |
| `BMS-HOOK-SERVICE` | Webhook and external integration services |
| `BMS-CLIENTS-PORTAL` | Client-facing portal |
| `BMS-CDN-ASSETS` | Public static assets |
| `BMS-DATABASE` | Database documentation and database governance |
| `BMS-CDIF` | Central development, integration and governance framework |

## 3. Governance and Integration

`BMS-CDIF` is the central governance and integration architecture
repository.

It provides the architectural coordination framework for the component
repositories. It does not replace their independent source code,
ownership or Git histories.

Changes affecting multiple components should be reviewed against the
integration architecture before implementation.

## 4. Database Preservation

`BMS-DATABASE` currently serves as a documentation and database
governance scaffold.

The original integrated BMS application and SQLite baseline remain in
`BMS-CHAMA-SYSTEM`.

Preservation requirements:

1. Keep the original SQLite database and application source intact.
2. Do not assume that the database scaffold contains the complete
   production schema or migration history.
3. Plan and verify database migration before moving operational data.
4. Never commit credentials, production database dumps or private
   member records.
5. Keep backups separate from public source repositories.

## 5. Repository Independence

Each component repository must retain:

- Its own `.git` directory and commit history.
- Its own `main` branch and remote configuration.
- Its own README and project description.
- Its own `.gitignore` and appropriate documentation.
- Its own change review and release process.

Do not run `git init` inside an existing component repository.

Do not copy one repository's `.git` directory into another.

Do not stage all component directories from the parent repository.

Use commands targeting the intended repository, for example:

```bash
git -C "$HOME/KDCN37K/WebDev/BMS-SYSTEM/BMS-CDIF" status
### 6\. Workspace Verification

The workspace script:

`setup-repositories.sh`

is a read-only verification utility. It checks the existence and Git state of the nine existing repositories.

It does not initialise repositories, stage files, create commits, configure remotes or push changes.

Run it with:

```bash
bash WebDev/BMS-SYSTEM/setup-repositories.sh
```

### 7\. Security and Deployment Rules

* Never commit `.env` files, access tokens, private keys or credentials.

* Do not expose private member, client or financial information.

* Review `.gitignore` before staging new files.

* Review staged changes before committing.

* Keep private member and financial documents in authorised storage.

* Treat Netlify configuration as deployment configuration that must match the actual application structure.

* API and webhook services require appropriate backend hosting and production integration; they are not automatically static websites.

* Public CDN assets must not contain confidential documents.

* Payment integrations must be tested and verified before production use.

### 8\. Git Change-Control Procedure

Perform changes one repository at a time.

Inside the intended repository:

```bash
git status --short --branch
git diff
git diff --cached
```

Stage only explicitly reviewed files. Then review the staged changes before committing.

Push only after verifying the intended remote, branch and commit.

Never force-push over existing repository history without an explicit recovery plan and approval.

### 9\. Workspace Principle

Preserve repository independence, protect the original BMS application baseline, maintain central integration governance and verify every cross-component change.

BMS CHAMA — Independent Components. Central Governance. Controlled Integration.
