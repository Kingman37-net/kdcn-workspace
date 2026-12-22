```markdown
---
tags: [pwnxss, xss, security, scanning, termux, python, web]
date: 2026-09-02
tool: "PwnXSS"
platform: "Termux"
category: "Security"
warning: "Use only on websites you own or have permission to test."
---

# PwnXSS in Termux – XSS Scanner Installation & Commands

PwnXSS is a Python-based XSS (Cross-Site Scripting) scanner used to find potential XSS vulnerabilities in web applications. It supports GET and POST requests, website crawling, custom payloads, and different scan options. You can easily install and use PwnXSS in Termux with a few simple commands.

> **⚠️ Important:** Use it only on websites you own or have permission to test.

---

## Features of the PwnXSS Tool

- Scan websites for XSS vulnerabilities.
- Crawl web pages automatically.
- Test GET and POST requests.
- Use custom XSS payloads.
- Set custom cookies and user agents.
- Configure proxy settings.

---

## Installation Commands

Follow the commands below to install PwnXSS in Termux. Run them one by one to complete the installation successfully.

### 1. Update Termux packages

```bash
pkg update && pkg upgrade -y
```

2. Install Git and Python

```bash
pkg install git python -y
```

3. Clone the PwnXSS repository

```bash
git clone https://github.com/pwn0sec/PwnXSS
```

4. Move into the project directory

```bash
cd PwnXSS
```

5. Install the required Python packages

```bash
pip install -r requirements.txt
```

6. Run PwnXSS

```bash
python3 pwnxss.py --help
```

PwnXSS is now installed and ready to use.

---

Usage Commands

After installing PwnXSS, you can use different commands to scan authorized websites, customize scan settings, and view tool information.

Help and Information

Display the help menu.

```bash
python3 pwnxss.py --help
```

Basic Scan

Scan a target URL.

```bash
python3 pwnxss.py -u http://example.com
```

Crawl Depth

Set the crawl depth.

```bash
python3 pwnxss.py -u http://example.com --depth 3
```

Payload Level

Set the payload level.

```bash
python3 pwnxss.py -u http://example.com --payload-level 6
```

Custom Payload

Use a custom payload.

```bash
python3 pwnxss.py -u http://example.com --payload "<script>alert(1)</script>"
```

Request Methods

Scan using the GET method.

```bash
python3 pwnxss.py -u http://example.com --method 0
```

Scan using the POST method.

```bash
python3 pwnxss.py -u http://example.com --method 1
```

Single Page Scan

Run a single-page scan without crawling.

```bash
python3 pwnxss.py -u http://example.com --single
```

Custom User-Agent

Use a custom User-Agent.

```bash
python3 pwnxss.py -u http://example.com --user-agent "Mozilla/5.0"
```

About the Tool

Display information about PwnXSS.

```bash
python3 pwnxss.py --about
```

Run the required command with your target URL, and PwnXSS will begin the selected scan and show the results in the terminal.

---

Overview

PwnXSS is a simple and useful XSS scanning tool for Termux that helps you learn how Cross-Site Scripting vulnerabilities are tested. It is easy to install, beginner-friendly, and suitable for educational purposes and authorized security testing.