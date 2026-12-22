---
tags:
  - termux
  - banner
  - customization
  - hacker
  - styling
date: 2026-09-02
tool: Termux Banner
platform: Termux
---

# Create Stylish & Hacker Style Banners in Termux
 
Termux Banner is a simple tool that is used to make the terminal look more attractive by showing custom names, colorful text styles, blinking effects, and hacker-style banner designs whenever Termux is opened. It is easy to use and helps to customize the terminal screen with stylish startup effects and personalized banner designs.

---

## Installation Commands

### 1. Update your Termux packages

```bash
pkg update && pkg upgrade
```

### 2. Install Termux Banner

```bash
pkg install python -y && pip install termux-banner && banner
```

> [!success] After installation, the setup menu will open automatically.

---

## Usage Commands

Open the tool anytime using:

```bash
banner
```

After opening the tool, you will see these banner options:

```
Banner Options :

blink         - Blink Evileyes
blink-fast    - Blink Fast Evileyes
box           - Add Name in Box
evilbox       - Add Name in Box with Evileye
change        - Change Banner Name
remove        - Remove Termux-Banner
add           - Install Termux Banner
about         - About Termux Banner
```

### Menu command options

| Option | Description |
|--------|-------------|
| `blink` | Blink evil-eye banner effect |
| `blink-fast` | Fast blinking evil-eye effect |
| `box` | Add your name inside a stylish box banner |
| `evilbox` | Add a boxed banner with evil-eye effects |
| `change` | Change the saved banner name |
| `remove` | Remove the custom Termux banner |
| `add` | Install or enable the Termux banner again |
| `about` | Display information about the Termux Banner tool |

Choose the option you want and the tool will automatically apply the selected banner style inside your Termux terminal.

---

## Create Custom Banner in Termux

You can also create your own custom Termux startup banner manually without using any extra banner tool or script. This method is simple, lightweight, and automatically displays a colorful system information screen whenever you open Termux.

### 1. Install the required packages

```bash
pkg install neofetch ruby -y
```

### 2. Install lolcat for rainbow color effects

```bash
gem install lolcat
```

### 3. Open the bashrc file

```bash
nano ../usr/etc/bash.bashrc
```

### 4. Add this custom banner code at the bottom

```bash
clear
neofetch | lolcat
```

### 5. Save the file

- Press `CTRL + O`
- Press `Enter` to confirm

### 6. Exit Nano

- Press `CTRL + X`

> [!success] Now restart Termux and a colorful Neofetch banner will automatically appear every time you open the terminal.

---

## End Note

Now your Termux terminal can display stylish and hacker-style banners with colorful effects, custom names, and system information. You can choose between the automated Termux Banner tool or create your own manual banner setup using Neofetch and lolcat. Customize your terminal startup to match your own style and workflow.