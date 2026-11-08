# Archive - KDCN37K

**Part of KDCN37K Workspace v2.0.0**
**Parent:** KDCN37K - KINGMAN DIGITAL CYBER NETWORK
**Role:** Historical storage. Not active work.

> **Core principle:** Learn in the lab. Validate through advanced review. Promote only approved outcomes into the trusted KDCN environment.
> Archive preserves history. It does not hide active work.

---

## What Is Archive?

Archive is the historical storage for KDCN37K.

It holds files and folders that are no longer active, but must be kept for history, reference, or audit. Once a file moves to Archive, it is frozen. You do not edit it in Archive. If you need it again, you restore a copy to its active folder and work there.

Archive is NOT a dumping ground. Every archived item must have a reason to be kept.

## What Belongs Here

- Old versions of README, ROADMAP, CHANGELOG that were replaced by new versions
- Old scripts that were replaced by improved versions
- Old configs that were replaced, but may be needed for reference
- Completed experiments from CyberLab that are finished, not active
- Old project drafts that are closed
- Old reports that are superseded

## What Does NOT Belong Here

- Active work. If you are still editing it, it stays in its active folder.
- Secrets. No passwords, tokens, private keys, credentials, client data. Secrets never go in Git, not even in Archive.
- Backups. Backups live in Backups/, not in Archive.
- Large binaries, APKs, videos. Those live in Assets/ or Backups/, not in Archive.
- Random files with no name or date. If you cannot explain why it is kept, delete it, do not archive it.

## Difference: Archive vs 99-ARCHIVE-ORIGINALS

These are two different archives, do not confuse them.

**KDCN37K/Archive**: Archive for KDCN37K workspace only. Old versions of 37K docs, scripts, configs, experiments.
**kingman-site/99-ARCHIVE-ORIGINALS**: Archive for the whole kingman-site ecosystem. Originals, legacy site files, historical originals for all kingman-site projects.
37K Archive is local to 37K. 99-ARCHIVE is ecosystem level.

## How To Archive

1. Confirm the file is truly no longer active.
2. Rename with date if needed. Example: README-old-2026-08-18.md
3. Move it to Archive, do not copy and leave original in active folder.
4. Add a short note in Archive README or in a file called ARCHIVE-INDEX.md if the item is important: what it was, why it was archived, when, what replaced it.
5. Commit with clear message. Example: Archive old ROADMAP, replaced by ROADMAP.md v2.0.0

## How To Restore

1. Do not edit the file inside Archive.
2. Copy it to its active folder with a new name or version.
3. Work on the copy in active folder.
4. Commit the restored version as new work.

## Current Archived Items

**roots-v1.0.0/**: All old root docs from v1.0.0 era, preserved together.
- Archive-README-old.md
- CHANGELOG-2026-07-14-old.md
- CHANGELOG-old.md
- CODE_OF_CONDUCT-old.md - old name, now CONDUCT.md
- LICENSE-old.md
- README-old.md
- ROADMAP-old.md
- SECURITY-2026-08-18-old.md
- VERSION-old

For full history of 37K, see ../ROADMAP.md and ../CHANGELOG.md.

## Rules

1. **Frozen** - Archived files are read-only history. Do not edit in place.
2. **Named** - Every file must have a clear name and date if it is a version.
3. **Explained** - Every archived item must have a reason: replaced, completed, closed.
4. **No secrets** - Archive follows same No Secrets In Git rule as whole KDCN.
5. **No active work** - If it is active, it does not belong here.
6. **Traceable** - Archiving must be committed with clear message, so Git history shows when and why it moved.

## Related Files

- **Parent README**: ../README.md - KDCN37K identity, pipeline, structure.
- **Parent Roadmap**: ../ROADMAP.md - 15 phase roadmap.
- **Parent Changelog**: ../CHANGELOG.md - Version history v1.0.0 to v2.0.0.

## Maintainer

**KINGMAN KE - KENNEDY KITHIYA KITANGA**
**KINGMAN DIGITAL CYBER NETWORK (KDCN)**
Established: **03 January 2021**

---

**KDCN37K Archive**
*Preserve history. Keep active work active.*
