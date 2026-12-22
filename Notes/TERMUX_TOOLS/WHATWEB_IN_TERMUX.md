---
title: "WhatWeb in Termux – Installation, Usage & Basic Commands"
description: "Installation, configuration, usage, and basic commands for WhatWeb on Termux."
tags:
  - termux
  - whatweb
  - reconnaissance
  - web-security
  - ruby
  - osint
category: "Cybersecurity"
platform: "Termux"
tool: "WhatWeb"
language: "Ruby"
status: "Active"
difficulty: "Beginner"
created: 2026-09-02
---

# WhatWeb in Termux – Installation, Usage & Basic Commands

## Overview

**WhatWeb** is a web technology identification tool used to determine the technologies running on a website.

It can help identify:

- CMS platforms
- Web frameworks
- Web servers
- JavaScript libraries
- Plugins
- Web technologies
- Server-side components
- Other detectable technologies

WhatWeb is useful for **reconnaissance, technology fingerprinting, and website analysis**.

> [!NOTE]
> Only scan websites and systems that you own or have explicit authorization to assess.

---

# Installation

## 1. Update Termux

Update the Termux package repository and upgrade installed packages.

```bash
pkg update && pkg upgrade


---

2. Install Required Packages

Install Git and Ruby.

pkg install git ruby -y


---

3. Install Bundler

Bundler is required to manage the Ruby dependencies used by WhatWeb.

gem install bundler


---

4. Clone the WhatWeb Repository

Clone the official WhatWeb repository from GitHub.

git clone https://github.com/urbanadventurer/WhatWeb.git


---

5. Enter the WhatWeb Directory

cd WhatWeb


---

6. Install Ruby Dependencies

Install the required Ruby gems.

bundle install


---

Running WhatWeb

Run WhatWeb directly through Ruby:

ruby whatweb https://example.com

Replace:

https://example.com

with the website you are authorized to analyze.


---

Optional: Make WhatWeb Global

You can create a symbolic link so that whatweb can be executed from any directory.

ln -s $PWD/whatweb $PREFIX/bin/whatweb

After this, you can run:

whatweb https://example.com


---

Usage

Basic Website Scan

Scan a website for detected technologies.

whatweb https://example.com


---

Scan Multiple Websites

Create a target file containing one URL per line:

https://example.com
https://example.org
https://example.net

Save it as:

targets.txt

Then run:

whatweb -i targets.txt


---

Scan Levels

Increased Scan Level

Use scan level 3 for a more extensive scan.

whatweb -a 3 https://example.com


---

Aggressive Scan

Use scan level 4 for an aggressive scan.

whatweb -a 4 https://example.com

> [!WARNING] Higher aggression levels may generate more requests and interact more heavily with the target. Use them only where you have permission.




---

Output

Save Results to a File

Save the scan output as a text file.

whatweb https://example.com -o result.txt

The resulting file will be:

result.txt


---

Verbose Mode

Enable verbose output for more detailed information.

whatweb -v https://example.com


---

Command Reference

Task	Command

Update Termux	pkg update && pkg upgrade
Install Git & Ruby	pkg install git ruby -y
Install Bundler	gem install bundler
Clone WhatWeb	git clone https://github.com/urbanadventurer/WhatWeb.git
Enter directory	cd WhatWeb
Install dependencies	bundle install
Run with Ruby	ruby whatweb https://example.com
Create global command	ln -s $PWD/whatweb $PREFIX/bin/whatweb
Basic scan	whatweb https://example.com
Scan targets file	whatweb -i targets.txt
Scan level 3	whatweb -a 3 https://example.com
Aggressive scan	whatweb -a 4 https://example.com
Save output	whatweb https://example.com -o result.txt
Verbose mode	whatweb -v https://example.com



---

Quick Installation

For a fresh Termux environment, the core installation sequence is:

pkg update && pkg upgrade
pkg install git ruby -y
gem install bundler
git clone https://github.com/urbanadventurer/WhatWeb.git
cd WhatWeb
bundle install
ruby whatweb https://example.com


---

Quick Reference

Basic Scan

whatweb https://example.com

Multiple Targets

whatweb -i targets.txt

Higher Detection Level

whatweb -a 3 https://example.com

Aggressive Scan

whatweb -a 4 https://example.com

Save Results

whatweb https://example.com -o result.txt

Verbose Output

whatweb -v https://example.com


---