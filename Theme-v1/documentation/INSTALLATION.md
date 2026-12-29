# Installation Guide

## 1. Scope

This guide covers installation of KDCN Theme-v1 in Termux. The supplied installer configures the project's shell-startup integration. It does not install third-party packages, download fonts, overwrite Termux colours, or select a banner.

## 2. Requirements

- Android with Termux installed.
- Bash available in Termux.
- The complete `Theme-v1` project directory.
- Standard command-line utilities used by the installer: `awk`, `find`, `grep`, `chmod`, `cp`, `mv`, and `date`.

The project should be run as the ordinary Termux user. Root access is not required for the installation procedure in this guide.

## 3. Prepare the project

Move or extract the project into the intended location. The documented working location is:

```bash
~/KDCN37K/Theme-v1
```

Change into that directory:

```bash
cd ~/KDCN37K/Theme-v1
```

Check that the expected files are present:

```bash
tree -L 3
```

## 4. Run the installer

```bash
bash ./INSTALL.sh
```

The installer:

1. Resolves the project directory from the installer's own location.
2. Checks for the expected project files.
3. Creates `~/.termux/fonts/` if it does not already exist.
4. Marks project `.sh` files as user-executable.
5. Detects `.bashrc` or `.zshrc` from the configured login shell.
6. Removes a previous block carrying its exact KDCN markers, then inserts one current block.
7. Creates a timestamped backup of the shell startup file before replacing it.

If marker pairs are malformed, the installer stops rather than replacing the startup file.

## 5. Optional prompt activation

The custom prompt is disabled by default. This protects a prompt that you may already have configured.

To enable it, add the following line to the relevant Bash startup file **above** the KDCN Theme-v1 integration block:

```bash
export KDCN_THEME_PROMPT=1
```

Then reload Bash:

```bash
source ~/.bashrc
```

To return to the previous prompt, remove the setting or change it to `0`, then reload the file. The installer does not modify unrelated `PS1` or `PROMPT_COMMAND` settings when the prompt is disabled.

The prompt module is Bash-specific. The installer may add the project path to `.zshrc` when Zsh is the configured shell, but this prompt module does not replace a Zsh prompt.

## 6. Verify installation

```bash
grep -n 'KDCN THEME-V1' ~/.bashrc 2>/dev/null || true
```

For Zsh, inspect `~/.zshrc` instead. Confirm that the integration block appears only once and that the backup file reported by the installer exists.

## 7. Uninstallation

From the project directory:

```bash
bash ./UNINSTALL.sh
```

The uninstaller removes only the block bounded by:

```text
# >>> KDCN THEME-V1 START >>>
# <<< KDCN THEME-V1 END <<<
```

It creates a timestamped backup first. It does not delete the project directory or any Termux appearance, font, or banner-state files.

## 8. Recovery

The installer and uninstaller create backup files next to the relevant shell startup file. To inspect available backups:

```bash
ls -lt ~/.bashrc.bak.* 2>/dev/null
ls -lt ~/.zshrc.bak.* 2>/dev/null
```

To restore a backup, first inspect the file and then copy the selected backup to the appropriate startup-file path. Do not restore a backup blindly if you have made later changes that you need to retain.

## 9. Troubleshooting

**Installer reports missing project files:** confirm that you are running `INSTALL.sh` from the complete project directory and that the folder names match the project tree.

**Installer reports unbalanced markers:** open the reported startup file and inspect the KDCN start/end marker pair. Correct the malformed pair manually before running the installer again.

**Prompt does not change:** confirm that you are using interactive Bash, that `KDCN_THEME_PROMPT=1` is set above the integration block, and that the startup file has been reloaded.

**Termux colours or font do not change:** this installer does not modify those settings. Use the corresponding project feature only after reviewing its implementation and the Termux configuration it writes.
