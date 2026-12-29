# Technical Guide

## 1. Architecture

KDCN Theme-v1 is arranged as a small shell-based application. The root contains the launcher and user-facing scripts; `config/` contains project settings; `engine/` contains rendering and information helpers; `assets/` stores supporting visual resources; and `documentation/` contains operational references.

The intended execution flow is:

```text
User
  |
  v
kdcn-theme.sh  (main entry point)
  |
  +--> banner.sh --------> engine/ascii-engine.sh
  |                     -> engine/image-engine.sh
  |
  +--> colors.sh --------> Termux colour configuration
  |
  +--> dashboard.sh -----> engine/system-info.sh
  |
  +--> prompt.sh --------> interactive Bash prompt (opt-in)
  |
  +--> config/theme.conf
```

This diagram is a module relationship guide based on the project structure and supplied source notes. The actual function calls and command-line options must match the code in each module.

## 2. Module responsibilities

### `kdcn-theme.sh`

The main entry point. It should validate the project root, load only the helper modules it requires, and dispatch user actions. It should not duplicate large theme catalogues or low-level rendering code that belongs in another module.

### `banner.sh`

Owns banner selection and presentation. The source information supplied for this project includes banner IDs, a banner subtitle, selected-banner state, and an enabled-state file. State should be validated before it is used. An unknown banner ID should produce a controlled fallback or a clear error rather than terminating the user's shell.

### `colors.sh`

Owns ANSI colour constants and colour-theme operations. Hex values should be validated before writing Termux configuration. When updating `~/.termux/colors.properties`, preserve a backup and write the file atomically where possible.

### `dashboard.sh`

Owns the dashboard display and the assembly of information provided by the engine modules. Keep system inspection read-only unless a clearly labelled user action requests a configuration change.

### `prompt.sh`

Provides the optional Bash prompt. It is designed to be sourced, only acts in interactive Bash, and remains disabled unless `KDCN_THEME_PROMPT=1` is set.

### `engine/ascii-engine.sh`

Provides reusable ASCII-art rendering functionality. Keep banner content separate from the renderer so that multiple banners can use the same display mechanism.

### `engine/image-engine.sh`

Provides image/banner rendering support. Any external image renderer is an optional dependency and should be checked before use. Missing optional tools should produce a helpful message; they should not break ordinary shell startup.

### `engine/system-info.sh`

Provides read-only system and environment information for the dashboard. Avoid expensive scans and avoid exposing secrets, tokens, private paths, or unrelated user data in dashboard output.

### `config/theme.conf`

Stores data settings. The existing file format must be respected by every reader. Do not evaluate the configuration as executable shell code unless that behaviour is explicitly part of the implementation and documented.

## 3. Catalogue data

The source notes describe colour records as:

```text
Name|BACKGROUND_HEX|FOREGROUND_HEX|CURSOR_HEX
```

and font records as:

```text
Font Name|Font Source URL
```

The source comments declare 150 theme entries and 105 font entries. Catalogue size should be checked against the actual arrays rather than trusted from comments alone. If IDs are based on array positions, inserting or reordering records can change saved selections; prefer stable IDs for future revisions.

## 4. State and persistence boundaries

The following are distinct persistence domains:

1. **Repository:** scripts, configuration templates, documentation, and logo assets.
2. **User state:** selected-banner and banner-enabled files in `$HOME`.
3. **Termux appearance:** `~/.termux/colors.properties`, `~/.termux/font.ttf`, and `~/.termux/fonts/`.
4. **Shell startup:** `.bashrc` or `.zshrc` integration.

Install and uninstall operations should never silently cross these boundaries. The installer included with this documentation only manages the shell integration and creates the fonts directory; it does not overwrite theme state or Termux appearance files.

## 5. Shell-scripting standards

- Quote path variables: `"$path"`.
- Resolve the project root relative to the script file, not the caller's current directory.
- Use `set -euo pipefail` for standalone management scripts where all commands are compatible with it.
- Check optional commands with `command -v` before use.
- Validate IDs, colour values, file paths, and user input before writing files.
- Use temporary files and atomic replacement for configuration updates.
- Back up existing configuration before modifying it.
- Keep functions namespaced to avoid collisions with user shell functions.
- Keep interactive output out of non-interactive shell startup.
- Send diagnostics to standard error and return meaningful exit codes.

## 6. Security and privacy considerations

A terminal theme should not require elevated privileges. Avoid `sudo`, root-only operations, credential collection, or broad permission changes. Do not print environment variables wholesale: they may contain API keys or tokens. Do not download and execute remote shell scripts as part of font installation. Downloaded font files should be treated as data and checked before becoming the active font.

Any operation writing to `.bashrc`, `.zshrc`, `colors.properties`, or `font.ttf` must have a narrow scope, a backup, and a recoverable failure path.

## 7. Testing checklist

Before a release or a major change:

- Run `bash -n` against every Bash script.
- Run the installer in a test HOME directory before using it on the main Termux profile.
- Confirm repeated installation does not duplicate the managed startup block.
- Confirm uninstallation removes only the managed block.
- Confirm a malformed marker pair causes a safe stop.
- Confirm non-interactive shells are not given an interactive prompt.
- Test missing optional image-rendering tools.
- Check all catalogue entries for valid field counts and colour formats.
- Confirm font downloads fail safely and do not replace the active font on error.
- Confirm user-home state and existing Termux appearance files survive install and uninstall unchanged.

## 8. Maintenance notes

Update this guide whenever module interfaces, state-file formats, configuration keys, catalogue IDs, or external dependencies change. Documentation should describe behaviour that is implemented and tested; planned features should be labelled as planned rather than presented as available commands.
