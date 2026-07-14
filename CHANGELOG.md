# KDCN37K Workspace Changelog

All notable changes to this project will be documented in this file.

---

## [2.0.0] - 2026-07-14

### Added
- Unified `kdcn` Master Command Engine with subcommands:
  - `kdcn backup` - Triggers Google Drive backup
  - `kdcn health` - Runs system health monitor
  - `kdcn dashboard` - Launches KINGMAN dashboard
  - `kdcn keyboard` - Reloads custom keyboard layout
  - `kdcn theme` - Applies color scheme
  - `kdcn osint` - Launches OSINT Center
  - `kdcn status` - Checks Git, Cloud, and SSH status
  - `kdcn update` - Pulls latest GitHub changes
- Professional CLI interface with help menu
- ROADMAP.md added for version tracking
- John the Ripper integrated into Tools/John/ with dedicated John_lab
- Integrated all Core/Scripts/Theme/Keyboard folders into system PATH
- Moved `~/storage` into KDCN37K/ for better asset management

### Changed
- Upgraded Core/kdcn to a full command engine
- Structured all scripts to be callable via kdcn subcommands
- README.md updated to reflect new kdcn commands
- Locked Version 2.0 as Professional Release

### Fixed
- Resolved rclone OAuth "retiring client_id" warning by implementing custom Google Cloud credentials
- Removed SSH agent socket "non file/directory" notices during backup (--exclude)
- Corrected toilet font error by switching to 'future' font
- Cleaned up redundant symlinks (john moved to $PREFIX/bin)

---

## [1.1.0] - 2026-07-12

### Added
- Backup automation (backup.sh) with full Google Drive sync
- Health monitor script (health-monitor.sh)
- Git improvements (save alias for one-command commit/push)
- Better logging (backup.log)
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
- Ubuntu (Proot-Distro) support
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
