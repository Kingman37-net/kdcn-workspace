---
tags: [termux, links, browser, web, terminal]
date: 2026-09-07
tool: "Links"
platform: "Termux"
category: "Web Browser"
---

# Links in Termux – Simple Terminal Web Browser

Links is a simple and lightweight web browser that runs in the terminal. It allows you to visit websites, read web pages, search online, and download files using simple commands. You can use the keyboard shortcuts to navigate through websites and it can also help you to find the HTTP headers and check document details.

> [!note] Use text mode for lightweight browsing.

---

## What You Can Do with Links

- Open websites in the terminal.
- Browse web pages using keyboard controls.
- Search for text on a page.
- View HTTP headers.
- Download files from websites.
- Check basic document information.
- Look up a hostname.
- Use text mode for lightweight browsing.

---

## Install Links in Termux

Links can be installed easily in Termux with a single command. Run the command below to start the installation.

### 1. Update the Termux package list first

```bash
pkg update
```

### 2. Install Links

```bash
pkg install links -y
```

[!info] It requires around 5MB of internet data.

### 3. Check the installed version

```bash
links -version
```

---

## Links Tool Usage Commands

After installing Links, you can start using it with simple commands. Below are some useful commands for browsing websites and using Links in the terminal.

### Open a website

```bash
links https://example.com
```

### Open Links without a URL

```bash
links
```

## Then press g to enter a URL.

### Look up a hostname

```bash
links -lookup example.com
```

### Open a website in text mode

```bash
links -no-g https://example.com
```

## Display formatted webpage content directly in the terminal

```bash
links -dump https://example.com
```

### Display the raw, unformatted data stream

```bash
links -source https://example.com
```

### Set the output width when using dump mode

```bash
links -dump -width 80 https://example.com
```

### Show the help page

```bash
links -help
```

---

## Useful Keyboard Controls

While browsing a page, you can use these keys:

Key Action
↑ / ↓ Select a link
Enter / → Open the selected link
← / z Go back
g Enter a URL
G Enter a URL based on the current URL
Ctrl + R Reload the page
/ Search for text
n Find the next match
N Find the previous match
? Search backward
d Download
s Open bookmarks
= Show document information
\ View the document source
\| View HTTP headers
Esc Open the menu
q Quit or close the current window
Ctrl + C Quit Links
Ctrl + B Copy to clipboard
Ctrl + V Paste from clipboard

---

## Example Usage

### Open a website with:

```bash
links https://example.com
```

Then use the ↑ and ↓ keys to move between links and press Enter to open a selected link.

---

## End Note

Links is a simple and lightweight terminal web browser that allows you tobrowse websites, view HTTP headers, download files, and check document information directly from the Termux terminal. It is useful for quick web access without leaving the command line.

---

Copyright © 2026 - Termux Tools & Commands
