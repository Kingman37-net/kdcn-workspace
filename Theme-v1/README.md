# KDCN THEME-v1

**Project:** KDCN / KDCN 37K Cyber Security Terminal Theme  
**Platform:** Termux on Android (Bash-first)  
**Project directory:** `~/KDCN37K/Theme-v1`

## 1. Project overview

KDCN Theme-v1 is a modular terminal-customization project intended to bring a consistent visual identity and a manageable set of terminal tools to a Termux environment. Its structure separates the user-facing launcher and presentation scripts from configuration, reusable engines, assets, and technical documentation.

The source material shared for this project identifies the banner subtitle as:

> KDCN 37K CYBER SECURITY // SYSTEM ONLINE

The system is designed around these areas:

- **Terminal banner:** displays a selected terminal identity or ASCII banner.
- **Colour themes:** provides named foreground, background, and cursor colour combinations.
- **Font catalogue:** provides selectable font definitions and their source locations.
- **Dashboard and system information:** presents a terminal dashboard and basic environment information.
- **Shell prompt:** provides an optional custom Bash prompt.
- **Configuration and state:** keeps project settings separate from user-home state and Termux appearance files.

The names of modules describe their intended responsibilities. The exact commands and options available at runtime are defined by the implementation in the corresponding `.sh` files.

## 2. Project structure

```text
Theme-v1/
├── INSTALL.sh
├── README.md
├── UNINSTALL.sh
├── assets/
│   └── logo/
│       └── README.md
├── banner.sh
├── colors.sh
├── config/
│   └── theme.conf
├── dashboard.sh
├── documentation/
│   ├── CONFIGURATION.md
│   ├── INSTALLATION.md
│   └── TECHNICAL-GUIDE.md
├── engine/
│   ├── ascii-engine.sh
│   ├── image-engine.sh
│   └── system-info.sh
├── kdcn-theme.sh
└── prompt.sh
```

### Main files

| Path | Responsibility |
|---|---|
| `kdcn-theme.sh` | Main project entry point / command dispatcher. |
| `banner.sh` | Banner selection and display functions. |
| `colors.sh` | Terminal colour definitions and colour-related helpers. |
| `dashboard.sh` | Dashboard presentation and navigation. |
| `prompt.sh` | Optional Bash prompt integration. |
| `INSTALL.sh` | Validates the project and adds a reversible shell-startup integration block. |
| `UNINSTALL.sh` | Removes only the startup block created by this installer. |
| `config/theme.conf` | Project-level theme configuration. Existing keys in this file remain authoritative. |
| `engine/ascii-engine.sh` | ASCII-art rendering support. |
| `engine/image-engine.sh` | Image/banner rendering support, subject to the local Termux environment and installed tools. |
| `engine/system-info.sh` | System/environment information functions. |
| `documentation/` | Installation, configuration, and technical reference material. |
| `assets/logo/` | Location for approved project logo assets. |

## 3. Theme and font catalogue

The banner/theme source information shared for this project declares catalogues of **150 colour themes** and **105 font definitions**. Those figures describe the catalogue declarations in that source; they do not guarantee that every remote font URL is still available or that every theme has been tested on every terminal emulator.

A theme record is described in the source as:

```text
Name|BACKGROUND_HEX|FOREGROUND_HEX|CURSOR_HEX
```

A font record is described as:

```text
Font Name|Font Source URL
```

Review the actual source arrays before changing their ordering or identifiers. The selection logic may refer to an item by its array position or ID.

## 4. User-home state and Termux files

The source information supplied for this project refers to the following user-home state and Termux paths:

| Path | Purpose indicated by the source |
|---|---|
| `~/.kdcn37k_selected_banner` | Stores the selected banner identifier. |
| `~/.kdcn37k_banner_enabled` | Stores whether banner display is enabled. |
| `~/.termux/colors.properties` | Termux colour configuration file. |
| `~/.termux/font.ttf` | Active Termux font file. |
| `~/.termux/fonts/` | Directory for downloaded or stored font files. |

These files are outside the project directory. The installer in this package does not overwrite them, remove them, or change the active Termux font and colour settings.

## 5. Installation

From the project directory, run:

```bash
bash ./INSTALL.sh
```

The installer checks for the expected project files, prepares the standard Termux font directory, marks project shell scripts as executable, and adds a clearly marked integration block to the detected shell startup file. It creates a timestamped backup before changing an existing startup file.

The prompt is **opt-in**. To enable the custom Bash prompt, set `KDCN_THEME_PROMPT=1` in your Bash startup configuration before the KDCN Theme-v1 block. Leaving it unset preserves the existing prompt.

See [`documentation/INSTALLATION.md`](documentation/INSTALLATION.md) for details.

## 6. Configuration

Project settings belong in `config/theme.conf`. Termux appearance files and selection state belong in the user-home paths identified above. Do not copy unknown settings into `theme.conf`: retain the key names and value format already used by the current scripts.

See [`documentation/CONFIGURATION.md`](documentation/CONFIGURATION.md).

## 7. Uninstallation

From the project directory, run:

```bash
bash ./UNINSTALL.sh
```

The uninstaller removes only the marked KDCN Theme-v1 startup block. It does not delete the project folder, theme catalogues, downloaded fonts, Termux colour settings, selected-banner state, or other personal files.

## 8. Operational safety

- Run the project as the normal Termux user; root access is not required for the project structure described here.
- Review shell scripts before running them, especially scripts that download files or modify shell startup configuration.
- Keep a backup of `config/theme.conf` and any user-home Termux appearance files before changing theme or font behaviour.
- Do not paste remote font URLs into a shell command without checking their source and destination.
- Do not run an uninstaller or cleanup command that deletes user-home files unless the deletion scope is explicit and understood.
- The installer supplied here does not attempt to install packages, download fonts, or modify Termux appearance files.

## 9. Support and maintenance

When changing a module, update its documentation and preserve the separation between:

1. project files inside `Theme-v1/`;
2. user-home state files such as `.kdcn37k_selected_banner`;
3. Termux appearance files inside `~/.termux/`;
4. shell startup integration inside `.bashrc` or `.zshrc`.

This separation makes the project easier to update, audit, back up, and uninstall without damaging unrelated shell customizations.
