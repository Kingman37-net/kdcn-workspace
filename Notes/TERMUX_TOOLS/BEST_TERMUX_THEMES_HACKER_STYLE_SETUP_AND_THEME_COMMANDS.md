---'
title: "Best Termux Themes – Hacker-Style Setup & Theme Commands"
description: "A practical guide to customizing Termux with themes, Zsh, Bash, banners, colors, prompts, and terminal effects."
tags:

termux

themes

customization

zsh

bash

hacking

terminal
date: 2026-09-02
tool: "Termux Themes"
platform: "Termux"
category: "Terminal Customization"
status: "Active"
difficulty: "Beginner"
---

Best Termux Themes – Hacker-Style Setup & Theme Commands

Termux themes allow you to customize the appearance and overall experience of your terminal.

You can customize:

- Shell style
- Command prompts
- Terminal colors
- Banners
- ASCII artwork
- Zsh configuration
- Bash configuration
- Syntax highlighting
- Autosuggestions
- Command aliases
- Other terminal effects

With the right configuration, you can create a modern, colorful, professional, and cyber-style Termux environment directly on Android.

«[!NOTE]
These configurations are primarily for terminal customization and workflow improvements. They do not provide additional hacking capabilities by themselves.»

---

Termux-os Theme Installation

Termux-os is a third-party Termux customization tool that provides several options for configuring the terminal environment.

It may include features such as:

- Zsh setup
- Bash setup
- Custom banners
- Zsh themes
- Syntax highlighting
- Autosuggestions
- Terminal customization
- Cyber-style lock features

«[!WARNING]
Termux-os is a third-party script. Review its source code before executing it and understand which configuration files or system settings it modifies.»

---

Installation Commands

1. Update Termux

pkg update && pkg upgrade -y

2. Install Git

pkg install git -y

3. Clone the Repository

git clone https://github.com/h4ck3r0/Termux-os

4. Enter the Directory

cd Termux-os

5. Give Execution Permission

chmod +x *

6. Run the Installer

bash os.sh

After running the installer, a menu should appear with different Termux customization options.

---

Termux-os Menu Options

[01] Necessary Setup
[02] Zsh Setup
[03] Zsh Shell
[04] Bash Shell
[05] Zsh Banner
[06] Zsh Theme
[07] Highlight / AutoSuggest
[08] Add Cyber Lock (Top Security)
[09] Remove Lock
[10] Update Script
[00] Exit Terminal

Choose the option you want, and the script will apply the selected customization to your Termux environment.

«[!TIP]
If you are modifying your shell configuration, keep a backup of your existing ".bashrc" or ".zshrc" file before applying major changes.»

---

Termux-zsh Theme Installation

Termux-zsh is a third-party customization setup that configures the Zsh shell with themes, colorful prompts, and other terminal enhancements.

It can provide a cleaner and more visually customized Termux environment.

---

Installation Commands

1. Update Packages

pkg update && pkg upgrade -y

2. Install Required Packages

pkg install git zsh wget curl -y

3. Clone the Repository

git clone https://github.com/Sohil876/Termux-zsh

4. Enter the Directory

cd Termux-zsh

5. Run the Installer

bash setup.sh

The installer may ask for confirmation:

Install Termux-zsh?
  [1] Yes
  [2] No

>

Enter:

1

The script will then install and configure the Zsh theme.

Restart Termux after installation if the new shell configuration does not load automatically.

---

Revert to the Default Termux Shell

If you want to remove the Termux-zsh configuration and return to Bash, you can use:

rm -rf ~/.zshrc ~/.oh-my-zsh ~/.termux/shell ~/Termux-zsh && \
rm -f ~/.bash_profile ~/.profile ~/.zprofile ~/.zlogin && \
chsh -s bash && \
pkg remove zsh -y && \
termux-reload-settings

«[!WARNING]
This command removes several configuration files and the Zsh package. Back up any personal shell configuration before running it.»

---

Custom Hacker-Style Theme for Termux

Instead of using a third-party theme installer, you can create your own custom Termux theme manually.

This gives you direct control over:

- Terminal colors
- Startup banners
- Command prompts
- Aliases
- Shell behavior
- ASCII artwork
- Terminal effects

---

Create a Custom Bash Theme

1. Install Required Packages

pkg install figlet toilet nano ruby -y

2. Install lolcat

gem install lolcat

3. Open the Bash Configuration File

nano ~/.bashrc

4. Add the Custom Configuration

clear

echo ""
figlet "TERMUX" | lolcat
echo " Hacker Mode Activated " | lolcat
echo ""

PS1='\[\e[1;32m\]┌──(\u㉿termux)-[\w]
└─# \[\e[0m\]'

alias cls='clear'
alias update='pkg update && pkg upgrade -y'
alias install='pkg install'
alias ll='ls -la'

5. Save and Exit Nano

Press:

CTRL + X

Then:

Y

Then:

ENTER

6. Reload ".bashrc"

Apply the new configuration:

source ~/.bashrc

You can also restart Termux to load the configuration from a fresh shell session.

---

Custom Theme Components

Banner

The following command displays the "TERMUX" banner:

figlet "TERMUX" | lolcat

Custom Prompt

The "PS1" variable controls the Bash prompt:

PS1='\[\e[1;32m\]┌──(\u㉿termux)-[\w]
└─# \[\e[0m\]'

The prompt displays information such as:

- Current username
- Current working directory
- Custom terminal symbols
- Terminal colors

Command Aliases

The configuration also creates shortcuts:

alias cls='clear'
alias update='pkg update && pkg upgrade -y'
alias install='pkg install'
alias ll='ls -la'

For example:

update

runs:

pkg update && pkg upgrade -y

---

Remove Custom Theme

If you want to remove the custom Bash configuration:

rm -f ~/.bashrc

«[!WARNING]
Removing ".bashrc" deletes all custom Bash configuration stored in that file. If you have other settings or aliases there, back it up first.»

Recommended Backup

cp ~/.bashrc ~/.bashrc.backup

Then, if needed, restore it with:

cp ~/.bashrc.backup ~/.bashrc

---

Theme Comparison

Setup| Shell| Customization| Difficulty
Termux-os| Bash / Zsh| High| Beginner
Termux-zsh| Zsh| High| Beginner
Custom ".bashrc"| Bash| Very High| Beginner–Intermediate

---

Quick Reference

Task| Command
Update Termux| "pkg update && pkg upgrade -y"
Install Git| "pkg install git -y"
Clone Termux-os| "git clone https://github.com/h4ck3r0/Termux-os"
Enter Termux-os| "cd Termux-os"
Run Termux-os| "bash os.sh"
Install Zsh| "pkg install zsh -y"
Clone Termux-zsh| "git clone https://github.com/Sohil876/Termux-zsh"
Enter Termux-zsh| "cd Termux-zsh"
Run Termux-zsh| "bash setup.sh"
Edit Bash configuration| "nano ~/.bashrc"
Reload Bash configuration| "source ~/.bashrc"
Backup ".bashrc"| "cp ~/.bashrc ~/.bashrc.backup"
Clear terminal| "clear"
List files| "ls -la"

---

Recommended Workflow

For a clean and maintainable Termux customization setup:

Termux
│
├── Shell
│   ├── Bash
│   └── Zsh
│
├── Appearance
│   ├── Colors
│   ├── Prompt
│   └── Banner
│
├── Productivity
│   ├── Aliases
│   ├── Autosuggestions
│   └── Syntax Highlighting
│
└── Configuration
    ├── ~/.bashrc
    └── ~/.zshrc

Start with basic Bash customization, then move to Zsh and more advanced configuration as your workflow grows.

---

End Note

A well-configured Termux environment should be functional first and stylish second.

Themes, banners, prompts, aliases, and shell enhancements can make Termux more enjoyable and efficient, while understanding the underlying configuration gives you full control over your environment.

«Customize the terminal. Understand the shell. Build your own environment.»