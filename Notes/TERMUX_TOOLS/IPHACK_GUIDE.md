
```markdown
---
tags: [iphack, ip, domain, information, termux, python]
date: 2026-09-02
tool: IpHack
platform: Termux
---

# IpHack in Termux – IP Address and Website Information Tool

IpHack is a simple Python tool used to gather information about IP addresses and websites. It can check IP address details, find the IP address of a domain, and display information about your own IP address. It also provides features for checking website subdomains and directories.

> [!important] Use this tool only for educational purposes and on systems you own or have permission to test.

---

## Installation Commands

You can install IpHack in Termux using Python and a few required packages. Run the following commands one by one to download and install the tool.

### 1. Update Termux packages

```bash
```
```
pkg update && pkg upgrade -y
```

2. Install Python, wget, and unzip

```bash
pkg install python wget unzip -y
```

3. Clone the IpHack repository

```bash
git clone https://github.com/mishakorzik/IpHack
```

4. Go to the IpHack directory

```bash
cd IpHack
```

5. Install required pip modules

```bash
pip install pyproxify iphack rich colorama requests
```

6. Run the installation script

```bash
bash install.sh
```

[!success] IpHack is now installed and ready to use.

---

Usage Commands

After installing IpHack, start Python and import the IpHack module first. You can then use different commands to check IP addresses and website information.

1. Start Python

```bash
python
```

2. Import IpHack

```python
from iphack import ip
```

3. Check an IP address

```python
ip.address("8.8.8.8")
```

4. Find the IP address of a domain

```python
ip.domain("google.com")
```

5. Check your own IP address

```python
ip.my()
```

6. Find website subdomains

```python
ip.subdomains("example.com")
```

7. Find website directories

```python
ip.directory("example.com")
```

You can use these commands after importing the IpHack module to check IP addresses and gather basic information about websites.

---

End Note

IpHack is a simple Python tool for checking IP addresses and website information. It provides different commands for finding IP details, domains, subdomains, and directories from the terminal.

```

---

Just copy and paste this into a new Obsidian note – it's ready to go! Let me know if you need any other guides converted. 🚀