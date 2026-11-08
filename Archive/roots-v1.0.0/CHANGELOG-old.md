# KDCN37K Workspace Changelog

All notable changes to this project will be documented in this file.

This changelog follows Keep a Changelog style. Format: Added, Changed, Fixed, Security, Removed.
Versioning follows Semantic Versioning: MAJOR.MINOR.PATCH.
Full roadmap is in ROADMAP.md. Identity and structure are in README.md.

---

## [Unreleased] - In Progress

### Added
- New root README.md: Identity, pipeline 37K Lab to 47K Advanced Validation to KDCN OS Lock, structure, principles, workflow
- New Archive README.md: Archive rules, what belongs, what does not belong, how to archive, how to restore, difference between KDCN37K/Archive and kingman-site/99-ARCHIVE-ORIGINALS
- New ROADMAP.md: 15 phases with Status, Goal, Deliverables, Exit Criteria, Current Phase Phase 2 Documentation

### Changed
- ROADMAP.md rewritten from informal plan to professional roadmap with exit criteria per phase
- README.md rewritten from short overview with empty Project Structure to full identity and structure
- Archive workflow: Old README moved to Archive/Archive-README-old.md before overwrite, history preserved

### Fixed
- Fixed Archive README self-link: Now links to ../README.md, not to itself
- Fixed root README empty Project Structure: Now lists all 30 top-level directories

---

## [2.0.0] - 2026-07-14

### Added
- Unified kdcn Master Command Engine with subcommands:
- kdcn backup - Triggers Google Drive backup
- kdcn health - Runs system health monitor
- kdcn dashboard - Launches KINGMAN dashboard
- kdcn keyboard - Reloads custom keyboard layout
- kdcn theme - Applies color scheme
- kdcn osint - Launches OSINT Center
- kdcn status - Checks Git, Cloud, and SSH status
- kdcn update - Pulls latest GitHub changes
- Professional CLI interface with help menu
- ROADMAP.md added for version tracking
- John the Ripper integrated into Tools/John/ with dedicated John_lab
- Integrated all Core/Scripts/Theme/Keyboard folders into system PATH
- Moved ~/storage into KDCN37K/ for better asset management

### Changed
- Upgraded Core/kdcn to a full command engine
- Structured all scripts to be callable via kdcn subcommands
- README.md updated to reflect new kdcn commands
- Locked Version 2.0 as Professional Release

### Fixed
- Resolved rclone OAuth retiring client_id warning by implementing custom Google Cloud credentials
- Removed SSH agent socket non file/directory notices during backup, using exclude
- Corrected toilet font error by switching to future font
- Cleaned up redundant symlinks, john moved to $PREFIX/bin

---

## [1.1.0] - 2026-07-12

### Added
- Backup automation backup.sh with full Google Drive sync
- Health monitor script health-monitor.sh
- Git improvements, save alias for one-command commit/push
- Better logging backup.log
- Cleaner project structure

### Changed
- Restructured home directory: all files now properly contained within KDCN37K/
- Improved backup.sh to exclude temporary SSH agent files

---

## [1.0.0] - 2026-06-21

### Added
- Professional KDCN37K workspace structure
- Google Drive cloud backup using rclone
- Recovery system
- Configuration management
- Scripts management
- Ubuntu Proot-Distro support
- XFCE Desktop
- AVNC remote desktop support
- Custom Termux dashboard
- Professional aliases
- T-Header customization
- OSINT toolkit
- Web Development workspace
- CyberLab workspace
- Templates directory
- Reports directory
- Assets management
- Documentation structure

### Security
- Local backup support
- Cloud backup support
- Recovery architecture
- Workspace isolation

---

**Project Started:** 21 June 2026
**Maintained by:** KINGMAN DIGITAL CYBER NETWORK
**Maintainer:** KINGMAN KE - KENNEDY KITHIYA KITANGA
**Business Since:** 03 January 2021
