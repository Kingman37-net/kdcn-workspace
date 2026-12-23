# QEMU Documentation

## Purpose
Document the QEMU host requirements, guest architecture, disk format, installation media, launch scripts, and lifecycle.

## Current Lab Assets
- `../ISOs/alpine.iso` — supplied Alpine installation media.
- `../Images/alpine.img` — supplied guest disk image.
- `../Scripts/` — existing launch scripts.

## Operating Controls
Review the scripts before use. Confirm image paths and formats. Keep snapshots/backups before material guest changes. Prefer user-mode networking for basic lab connectivity; do not bridge the guest to another network unless explicitly approved. Avoid shared host folders containing personal or production data.

## Verification Record
Record QEMU version, host platform, guest boot result, network mode, disk integrity reference, and known issues.
