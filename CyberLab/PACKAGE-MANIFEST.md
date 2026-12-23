# CyberLab Complete Package Manifest

## Package
CyberLab Complete — expanded documentation and working structure.

## Source
Built from the user-supplied `CyberLab.zip`. Existing project files were retained unless they were short placeholder README files expanded into domain documentation or local sensitive configuration/key material excluded from the shareable archive.

## Included
- Existing CyberLab directory hierarchy.
- Existing MOBILE-TOOLKIT-MANUAL and its guides/assets, preserved.
- Existing governance policies and risk register, preserved.
- Expanded domain-specific README documentation.
- Practical review checklists, templates, CSV registers, and workflow records.
- Network intelligence documentation and safe example configuration files.
- Existing scripts, local lab examples, and QEMU assets.

## Excluded from the shared archive
- `Network/KDCN-CYBER-INTELLIGENCE/config/config.env`
- `Network/KDCN-CYBER-INTELLIGENCE/config/scan.env`
- `Tor/tor-browser-android-aarch64-15.0.26.apk.asc.key`

These files were excluded because their contents or key-material role cannot be safely classified for redistribution. Example configuration files are included instead. Recreate private local configuration on the device and obtain Tor verification material directly from the official Tor Project source.

## Important Limitations
Documentation and templates do not constitute implementation evidence. Review each procedure in the actual environment, validate compatibility, and mark a control as tested only after recording results. Existing scripts were preserved and not executed during package construction.

## Recommended First Review
1. Compare the archive with the current working copy.
2. Restore only necessary local configuration from a trusted local backup.
3. Verify that no credentials or private material are staged for Git.
4. Review the project status and commit in controlled stages.
