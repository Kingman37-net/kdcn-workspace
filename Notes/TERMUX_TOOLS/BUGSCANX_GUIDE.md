```markdown
---
tags: [bugscanx, security, scanning, network, termux, python]
date: 2026-09-02
tool: BugScanX
platform: Termux
---

# BugScanX in Termux – Web Security and Network Scanning Tool

BugScanX is a simple command-line tool that provides different scanning and information-gathering features. It includes a host scanner, subfinder, IP lookup, file toolkit, port scanner, DNS record lookup, and host information options. BugScanX is useful for learning basic web and network security tools from the terminal.

> [!important] Use this tool only on systems and networks you own or have permission to test.

---

## Installation Commands

### 1. Install Python

````
```bash
pkg install python -y
```

2. Install BugScanX using pip

```bash
pip install bugscan-x
```

[!success] BugScanX is now installed and ready to use.

---

Usage Commands

After installing BugScanX, run the tool to open its menu.

Run BugScanX

```bash
bugscan-x
```

The tool will display the following menu:

```
[1]  HOST SCANNER
[2]  SUBFINDER
[3]  IP LOOKUP
[4]  FILE TOOLKIT
[5]  PORT SCANNER
[6]  DNS RECORD
[7]  HOST INFO
[8]  HELP
[9]  UPDATE
[0]  EXIT

[-]  Your Choice:
```

Choose any option from the menu and follow the instructions shown by the tool. Each option provides a different feature for checking hosts, IP addresses, ports, DNS records, subdomains, and other information.

---

Menu Options

Option Description
1. HOST SCANNER Scan a target host and check available information.
2. SUBFINDER Find subdomains related to a target domain.
3. IP LOOKUP Look up information related to an IP address.
4. FILE TOOLKIT Use the available file-related features.
5. PORT SCANNER Check ports on a target host.
6. DNS RECORD Check DNS records for a domain.
7. HOST INFO Display information about a target host.
8. HELP Display the help information.
9. UPDATE Check for available updates.
10. EXIT Close BugScanX.

---

Saving Scan Results

BugScanX can save scan results in a file named after the target host or IP address, such as:

```
target_host_or_ip.txt
```

You can view the results file with:

```bash
cat file_name.txt
```

---

End Note

BugScanX is a simple tool that combines different host, IP, DNS, port, and subdomain features in one menu. It is easy to use and can save the results in a text file for later use.

```