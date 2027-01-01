# Configuration Guide

## 1. Configuration layers

KDCN Theme-v1 uses separate locations for project settings, user selection state, Termux appearance settings, and shell integration. Keeping these layers separate reduces accidental changes to unrelated files.

| Layer | Location | Responsibility |
|---|---|---|
| Project configuration | `config/theme.conf` | Project-level settings read by the theme scripts. |
| Banner state | `~/.kdcn37k_selected_banner` | Selected banner identifier, as indicated by the supplied source. |
| Banner enable state | `~/.kdcn37k_banner_enabled` | Banner enabled/disabled state, as indicated by the supplied source. |
| Termux colours | `~/.termux/colors.properties` | Termux terminal colour configuration. |
| Active font | `~/.termux/font.ttf` | Font file currently used by Termux. |
| Font collection | `~/.termux/fonts/` | Stored font files. |
| Shell integration | `~/.bashrc` or `~/.zshrc` | Reversible project startup block. |

## 2. `config/theme.conf`

`config/theme.conf` is the project configuration file. Preserve the existing key names, separators, and value formats used by the current scripts. The current configuration file should be inspected before adding or renaming keys because a shell script may depend on exact names.

Before editing:

```bash
cp -p config/theme.conf "config/theme.conf.bak.$(date +%Y%m%d-%H%M%S)"
cat config/theme.conf
```

After editing, review the diff or compare the backup with the new file. Do not put shell commands in `theme.conf` unless the parser is explicitly designed to execute shell code; configuration should be treated as data.

## 3. Colour theme record format

The supplied theme-source description specifies a four-field record:

```text
Theme Name|#BACKGROUND|#FOREGROUND|#CURSOR
```

Example format only:

```text
Example Blue|#061A40|#F2F2F2|#00A8FF
```

The example illustrates the field layout; it is not an instruction to add a new theme to the live catalogue. Use valid six-digit hexadecimal colours and retain the ordering expected by the selection function.

## 4. Font record format

The supplied font-source description specifies:

```text
Font Name|Font Source URL
```

Before using a remote URL, verify that it points to the intended font file and that the file is compatible with Termux. A URL appearing in a catalogue does not guarantee that it remains available. Keep downloaded files in `~/.termux/fonts/` and change the active `~/.termux/font.ttf` only through a reviewed font-selection operation.

## 5. Banner state

The source information identifies these state files:

```text
~/.kdcn37k_selected_banner
~/.kdcn37k_banner_enabled
```

Treat their contents as application state. Do not delete or rewrite them manually unless the banner-selection code's expected format is known. If a reset function is implemented later, it should explain exactly which state files it changes and back them up first.

## 6. Termux appearance files

Termux appearance files are outside the project repository:

- `~/.termux/colors.properties`
- `~/.termux/font.ttf`

Back them up before applying a theme or font:

```bash
mkdir -p "$HOME/.termux/backups"
[ ! -f "$HOME/.termux/colors.properties" ] || cp -p "$HOME/.termux/colors.properties" "$HOME/.termux/backups/colors.properties.$(date +%Y%m%d-%H%M%S)"
[ ! -f "$HOME/.termux/font.ttf" ] || cp -p "$HOME/.termux/font.ttf" "$HOME/.termux/backups/font.ttf.$(date +%Y%m%d-%H%M%S)"
```

The project installer does not modify these two files.

## 7. Optional Bash prompt

The prompt module is opt-in. Set:

```bash
export KDCN_THEME_PROMPT=1
```

above the KDCN block in `~/.bashrc`. Set it to `0` or remove the line to retain the existing prompt. This setting is separate from `config/theme.conf`.

## 8. Configuration change checklist

Before accepting a configuration change:

1. Back up the file being changed.
2. Confirm the exact key names and expected value format from the code that reads the file.
3. Validate colour values and font-file paths.
4. Confirm that selection IDs still match the catalogue order or identifiers.
5. Test the change in a new shell session.
6. Record the change in the relevant project documentation.
