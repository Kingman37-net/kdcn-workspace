# BMS CHAMA — Repository Import Guide

This pack contains starter and governance files for eight independent GitHub
repositories. Each directory is the proposed root of one repository. Create
the GitHub repositories first, then copy the contents of each matching folder
into that repository's root. Do not push this entire wrapper folder as one repo.

## Map existing workspace content into the repositories

| Existing BMS workspace path | Destination repository path |
|---|---|
| `01-PUBLIC-SITE/docs/` | `BMS-PUBLIC-SITE/docs/` |
| `02-MEMBERS-PORTAL/docs/` | `BMS-MEMBERS-PORTAL/docs/` |
| `03-ADMIN-PORTAL/admin/` | `BMS-ADMIN-PORTAL/admin/` |
| `04-API-SERVICE/api/` | `BMS-API-SERVICE/api/` |
| `05-HOOK-SERVICE/` | `BMS-HOOK-SERVICE/` |
| `06-CLIENTS-PORTAL/` | `BMS-CLIENTS-PORTAL/docs/` (when implemented) |
| `07-CDN-ASSETS/` | `BMS-CDN-ASSETS/public/` |
| `08-DATABASE/database/schema/` | `BMS-DATABASE/database/schema/` |
| `08-DATABASE/database/seeds/` | `BMS-DATABASE/database/seeds/` |
| `08-DATABASE/database/migrations/` | `BMS-DATABASE/database/migrations/` |

Also move the matching tests and documentation into the repository that owns
the feature, or keep cross-system tests and architecture records in a separately
versioned engineering/documentation repository. Do not silently discard them.

## Important preservation rules

1. This pack does not contain your existing application source code or SQL schema contents. Copy those from your local BMS workspace.
2. Preserve the existing API `package.json`, routes and tested application code. Review and merge the supplied documentation rather than replacing working files blindly.
3. Do not copy `api/bodmas.db` into GitHub. Keep it backed up privately and use it only during the planned migration.
4. Do not commit `.env`, credentials, production database dumps, real member records or private files.
5. Check `.gitignore` before staging. Review `git status` and `git diff --cached` before every push.
6. The Netlify configuration is a starting point. Confirm the publish directory matches the actual files after extraction.
7. The API and hook repositories require server hosting and production integration; they are not static Netlify sites by default.
8. `BMS-CDN-ASSETS` is for public assets only. Use private object storage with authorisation for member and financial documents.
9. The hook documentation defines a target flow, not a completed or production-certified Daraja integration.

## Example initial Git setup

Run these commands inside each repository directory after copying its contents
and creating the matching empty GitHub repository:

```bash
git init -b main
git add .
git status --short
git diff --cached
git commit -m "chore: initialise BMS component repository"
git remote add origin git@github.com:Kingman37-net/REPOSITORY-NAME.git
git push -u origin main
```

Replace `REPOSITORY-NAME` with the exact repository name. Add a GitLab mirror
only after the GitHub origin is verified. Never force-push to overwrite an
existing repository without first inspecting its history.
